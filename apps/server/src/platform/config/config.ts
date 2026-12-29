import { z } from 'zod';

export const APP_CONFIG = Symbol('APP_CONFIG');

export type NodeEnvironment = 'development' | 'test' | 'production';
export type LogLevel = 'fatal' | 'error' | 'warn' | 'info' | 'debug' | 'trace' | 'silent';
export type Platform = 'android' | 'ios';

export interface AppVersionSettings {
  readonly android: {
    readonly minimumVersion: string;
    readonly minimumBuild: number;
  };
  readonly ios: {
    readonly minimumVersion: string;
    readonly minimumBuild: number;
  };
  readonly recommendedVersion: string | null;
  readonly updateUrl: {
    readonly android: string;
    readonly ios: string;
  };
  readonly webConsoleUrl: string | null;
}

export interface EmailSettings {
  readonly resendApiKey: string | null;
  readonly from: string;
}

export interface AppConfig {
  readonly nodeEnv: NodeEnvironment;
  readonly isProduction: boolean;
  readonly apiPort: number;
  readonly apiHost: string;
  readonly logLevel: LogLevel;
  readonly databaseUrl: string;
  readonly redisUrl: string;
  readonly databasePoolMax: number;
  readonly appVersion: AppVersionSettings;
  readonly email: EmailSettings;
}

const semverPattern = /^[0-9]+\.[0-9]+\.[0-9]+([+-][A-Za-z0-9.-]+)?$/;

const optionalString = <T extends z.ZodTypeAny>(schema: T) =>
  z.preprocess(
    (value) => (typeof value === 'string' && value.trim() === '' ? undefined : value),
    schema.optional(),
  );

const optionalSemver = optionalString(z.string().regex(semverPattern));
const optionalUrl = optionalString(z.string().url());

const environmentSchema = z
  .object({
    NODE_ENV: z.enum(['development', 'test', 'production']).default('development'),
    API_PORT: z.coerce.number().int().min(1).max(65535).default(3000),
    API_HOST: z.string().min(1).default('0.0.0.0'),
    LOG_LEVEL: z
      .enum(['fatal', 'error', 'warn', 'info', 'debug', 'trace', 'silent'])
      .default('info'),
    DATABASE_URL: z
      .string()
      .refine(
        (value) => value.startsWith('postgres://') || value.startsWith('postgresql://'),
        'DATABASE_URL must be a PostgreSQL connection URL',
      ),
    DB_POOL_MAX: z.coerce.number().int().min(1).max(100).default(10),
    REDIS_URL: z
      .string()
      .refine(
        (value) => value.startsWith('redis://') || value.startsWith('rediss://'),
        'REDIS_URL must be a Redis connection URL',
      ),
    APP_MIN_VERSION_ANDROID: z.string().regex(semverPattern).default('0.1.0'),
    APP_MIN_BUILD_ANDROID: z.coerce.number().int().min(1).default(1),
    APP_MIN_VERSION_IOS: z.string().regex(semverPattern).default('0.1.0'),
    APP_MIN_BUILD_IOS: z.coerce.number().int().min(1).default(1),
    APP_RECOMMENDED_VERSION: optionalSemver,
    APP_UPDATE_URL_ANDROID: z.string().url(),
    APP_UPDATE_URL_IOS: z.string().url(),
    WEB_CONSOLE_URL: optionalUrl,
    RESEND_API_KEY: optionalString(z.string().min(1)),
    EMAIL_FROM: optionalString(
      z
        .string()
        .min(3)
        .refine(
          (value) => value.includes('@') && !value.includes('\n'),
          'EMAIL_FROM must contain an email address',
        ),
    ),
  })
  .superRefine((value, context) => {
    if (value.NODE_ENV !== 'production') {
      return;
    }
    if (value.RESEND_API_KEY === undefined) {
      context.addIssue({
        code: 'custom',
        path: ['RESEND_API_KEY'],
        message: 'RESEND_API_KEY is required in production',
      });
    }
    if (value.EMAIL_FROM === undefined) {
      context.addIssue({
        code: 'custom',
        path: ['EMAIL_FROM'],
        message: 'EMAIL_FROM is required in production',
      });
    }
  });

function developmentDefaults(environment: NodeJS.ProcessEnv): NodeJS.ProcessEnv {
  return {
    DATABASE_URL: 'postgresql://reliabilityos_app:local_app_password@localhost:5432/reliabilityos',
    REDIS_URL: 'redis://localhost:6379',
    APP_UPDATE_URL_ANDROID: 'https://updates.reliabilityos.invalid/android',
    APP_UPDATE_URL_IOS: 'https://updates.reliabilityos.invalid/ios',
    WEB_CONSOLE_URL: 'https://app.reliabilityos.invalid',
    EMAIL_FROM: 'onboarding@resend.dev',
    ...environment,
  };
}

export function loadConfig(rawEnvironment: NodeJS.ProcessEnv = process.env): AppConfig {
  const nodeEnvironment = rawEnvironment.NODE_ENV ?? 'development';
  const candidate =
    nodeEnvironment === 'production' ? rawEnvironment : developmentDefaults(rawEnvironment);
  const parsed = environmentSchema.safeParse(candidate);

  if (!parsed.success) {
    const issues = parsed.error.issues
      .map((issue) => `${issue.path.join('.') || 'environment'}: ${issue.message}`)
      .join('; ');
    throw new Error(`Invalid environment configuration: ${issues}`);
  }

  const environment = parsed.data;
  return Object.freeze({
    nodeEnv: environment.NODE_ENV,
    isProduction: environment.NODE_ENV === 'production',
    apiPort: environment.API_PORT,
    apiHost: environment.API_HOST,
    logLevel: environment.LOG_LEVEL,
    databaseUrl: environment.DATABASE_URL,
    redisUrl: environment.REDIS_URL,
    databasePoolMax: environment.DB_POOL_MAX,
    appVersion: Object.freeze({
      android: Object.freeze({
        minimumVersion: environment.APP_MIN_VERSION_ANDROID,
        minimumBuild: environment.APP_MIN_BUILD_ANDROID,
      }),
      ios: Object.freeze({
        minimumVersion: environment.APP_MIN_VERSION_IOS,
        minimumBuild: environment.APP_MIN_BUILD_IOS,
      }),
      recommendedVersion: environment.APP_RECOMMENDED_VERSION ?? null,
      updateUrl: Object.freeze({
        android: environment.APP_UPDATE_URL_ANDROID,
        ios: environment.APP_UPDATE_URL_IOS,
      }),
      webConsoleUrl: environment.WEB_CONSOLE_URL ?? null,
    }),
    email: Object.freeze({
      resendApiKey: environment.RESEND_API_KEY ?? null,
      from: environment.EMAIL_FROM ?? 'onboarding@resend.dev',
    }),
  });
}
