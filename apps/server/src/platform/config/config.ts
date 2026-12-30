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

export interface AuthSettings {
  readonly jwtSecret: string;
  readonly mfaEncryptionKey: string;
  readonly invitationLinkBaseUrl: string;
  readonly passwordResetLinkBaseUrl: string;
  readonly invitationTtlHours: number;
  readonly passwordResetTtlMinutes: number;
  readonly loginRateLimitMaxAttempts: number;
  readonly loginRateLimitWindowSeconds: number;
  readonly loginRateLimitIpMaxAttempts: number;
  readonly forgotRateLimitMaxAttempts: number;
}

export interface OutboxSettings {
  readonly maxAttempts: number;
  readonly retryBaseDelaySeconds: number;
  readonly leaseSeconds: number;
  readonly pollIntervalMs: number;
}

export interface IncidentSettings {
  readonly reopenWindowMinutes: number;
}

export interface AlertSettings {
  readonly flappingTransitions: number;
  readonly flappingWindowMinutes: number;
}

export interface IngestionSettings {
  readonly rateLimitPerMinute: number;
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
  readonly auth: AuthSettings;
  readonly outbox: OutboxSettings;
  readonly incidents: IncidentSettings;
  readonly alerts: AlertSettings;
  readonly ingestion: IngestionSettings;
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
    JWT_SECRET: optionalString(z.string().min(32)),
    MFA_ENCRYPTION_KEY: optionalString(
      z.string().refine((value) => {
        try {
          return Buffer.from(value, 'base64').length === 32;
        } catch {
          return false;
        }
      }, 'MFA_ENCRYPTION_KEY must be a base64-encoded 32-byte key'),
    ),
    INVITATION_LINK_BASE_URL: optionalUrl,
    PASSWORD_RESET_LINK_BASE_URL: optionalUrl,
    INVITATION_TTL_HOURS: z.coerce.number().int().min(1).max(720).default(72),
    PASSWORD_RESET_TTL_MINUTES: z.coerce.number().int().min(5).max(1440).default(60),
    LOGIN_RATE_LIMIT_MAX_ATTEMPTS: z.coerce.number().int().min(1).max(100).default(8),
    LOGIN_RATE_LIMIT_WINDOW_SECONDS: z.coerce.number().int().min(30).max(86400).default(900),
    LOGIN_RATE_LIMIT_IP_MAX_ATTEMPTS: z.coerce.number().int().min(1).max(1000).default(30),
    FORGOT_RATE_LIMIT_MAX_ATTEMPTS: z.coerce.number().int().min(1).max(100).default(5),
    OUTBOX_MAX_ATTEMPTS: z.coerce.number().int().min(1).max(100).default(8),
    OUTBOX_RETRY_BASE_DELAY_SECONDS: z.coerce.number().int().min(1).max(3600).default(30),
    OUTBOX_LEASE_SECONDS: z.coerce.number().int().min(5).max(3600).default(60),
    OUTBOX_POLL_INTERVAL_MS: z.coerce.number().int().min(100).max(60000).default(500),
    INCIDENT_REOPEN_WINDOW_MINUTES: z.coerce.number().int().min(1).max(10080).default(30),
    ALERT_FLAPPING_TRANSITIONS: z.coerce.number().int().min(2).max(100).default(4),
    ALERT_FLAPPING_WINDOW_MINUTES: z.coerce.number().int().min(1).max(1440).default(15),
    INGEST_RATE_LIMIT_PER_MINUTE: z.coerce.number().int().min(1).max(100000).default(600),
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
    if (value.JWT_SECRET === undefined) {
      context.addIssue({
        code: 'custom',
        path: ['JWT_SECRET'],
        message: 'JWT_SECRET is required in production',
      });
    }
    if (value.MFA_ENCRYPTION_KEY === undefined) {
      context.addIssue({
        code: 'custom',
        path: ['MFA_ENCRYPTION_KEY'],
        message: 'MFA_ENCRYPTION_KEY is required in production',
      });
    }
    if (value.INVITATION_LINK_BASE_URL === undefined) {
      context.addIssue({
        code: 'custom',
        path: ['INVITATION_LINK_BASE_URL'],
        message: 'INVITATION_LINK_BASE_URL is required in production',
      });
    }
    if (value.PASSWORD_RESET_LINK_BASE_URL === undefined) {
      context.addIssue({
        code: 'custom',
        path: ['PASSWORD_RESET_LINK_BASE_URL'],
        message: 'PASSWORD_RESET_LINK_BASE_URL is required in production',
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
    JWT_SECRET: 'local-development-jwt-secret-change-before-production-0123456789',
    MFA_ENCRYPTION_KEY: 'MDEyMzQ1Njc4OWFiY2RlZjAxMjM0NTY3ODlhYmNkZWY=',
    INVITATION_LINK_BASE_URL: 'https://app.reliabilityos.invalid/invitations',
    PASSWORD_RESET_LINK_BASE_URL: 'https://app.reliabilityos.invalid/reset-password',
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
    auth: Object.freeze({
      jwtSecret: environment.JWT_SECRET ?? '',
      mfaEncryptionKey: environment.MFA_ENCRYPTION_KEY ?? '',
      invitationLinkBaseUrl: environment.INVITATION_LINK_BASE_URL ?? '',
      passwordResetLinkBaseUrl: environment.PASSWORD_RESET_LINK_BASE_URL ?? '',
      invitationTtlHours: environment.INVITATION_TTL_HOURS,
      passwordResetTtlMinutes: environment.PASSWORD_RESET_TTL_MINUTES,
      loginRateLimitMaxAttempts: environment.LOGIN_RATE_LIMIT_MAX_ATTEMPTS,
      loginRateLimitWindowSeconds: environment.LOGIN_RATE_LIMIT_WINDOW_SECONDS,
      loginRateLimitIpMaxAttempts: environment.LOGIN_RATE_LIMIT_IP_MAX_ATTEMPTS,
      forgotRateLimitMaxAttempts: environment.FORGOT_RATE_LIMIT_MAX_ATTEMPTS,
    }),
    outbox: Object.freeze({
      maxAttempts: environment.OUTBOX_MAX_ATTEMPTS,
      retryBaseDelaySeconds: environment.OUTBOX_RETRY_BASE_DELAY_SECONDS,
      leaseSeconds: environment.OUTBOX_LEASE_SECONDS,
      pollIntervalMs: environment.OUTBOX_POLL_INTERVAL_MS,
    }),
    incidents: Object.freeze({
      reopenWindowMinutes: environment.INCIDENT_REOPEN_WINDOW_MINUTES,
    }),
    alerts: Object.freeze({
      flappingTransitions: environment.ALERT_FLAPPING_TRANSITIONS,
      flappingWindowMinutes: environment.ALERT_FLAPPING_WINDOW_MINUTES,
    }),
    ingestion: Object.freeze({
      rateLimitPerMinute: environment.INGEST_RATE_LIMIT_PER_MINUTE,
    }),
  });
}
