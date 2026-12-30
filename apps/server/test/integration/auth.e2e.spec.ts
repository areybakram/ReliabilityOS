import 'reflect-metadata';

import { randomUUID } from 'node:crypto';
import { resolve } from 'node:path';

import { PostgreSqlContainer, type StartedPostgreSqlContainer } from '@testcontainers/postgresql';
import { RedisContainer, type StartedRedisContainer } from '@testcontainers/redis';
import type { NestFastifyApplication } from '@nestjs/platform-fastify';
import { Test } from '@nestjs/testing';
import { drizzle } from 'drizzle-orm/node-postgres';
import { migrate } from 'drizzle-orm/node-postgres/migrator';
import { Secret, TOTP } from 'otpauth';
import { Pool } from 'pg';
import { afterAll, beforeAll, describe, expect, it } from 'vitest';

import { AppModule } from '../../src/app/app.module';
import { APP_CONFIG, loadConfig, type AppConfig } from '../../src/platform/config/config';
import { configureApplication } from '../../src/platform/http/configure-application';
import { createFastifyAdapter } from '../../src/platform/http/fastify-adapter';

const migratorUser = 'reliabilityos_migrator';
const migratorPassword = 'local_migrator_password';
const appUser = 'reliabilityos_app';
const appPassword = 'local_app_password';
const databaseName = 'reliabilityos';
const password = 'Correct-Horse-Battery-9';

interface Device {
  installationId: string;
  platform: 'android' | 'ios';
  deviceName: string;
  osVersion: string;
  appVersion: string;
}

interface UserBody {
  id: string;
  email: string;
  fullName: string;
  mfaEnabled: boolean;
}

interface MembershipBody {
  organizationId: string;
  name: string;
  role: string;
  status: string;
  permissions: string[];
}

interface SessionBody {
  accessToken: string;
  accessTokenExpiresAt: string;
  refreshToken: string;
  refreshTokenExpiresAt: string;
  user: UserBody;
  organizations: MembershipBody[];
  activeOrganizationId: string | null;
}

interface LoginBody {
  status: 'authenticated' | 'mfa_required';
  accessToken?: string;
  refreshToken?: string;
  challengeToken?: string;
  user?: UserBody;
  organizations?: MembershipBody[];
}

interface ErrorBody {
  code: string;
  requestId: string;
}

function device(): Device {
  return {
    installationId: randomUUID(),
    platform: 'android',
    deviceName: 'Test Phone',
    osVersion: '17',
    appVersion: '0.1.0',
  };
}

function appConnectionUri(container: StartedPostgreSqlContainer): string {
  const url = new URL(container.getConnectionUri());
  url.username = appUser;
  url.password = appPassword;
  return url.toString();
}

function totpCode(secretBase32: string, email: string): string {
  return new TOTP({
    issuer: 'ReliabilityOS',
    label: email,
    algorithm: 'SHA1',
    digits: 6,
    period: 30,
    secret: Secret.fromBase32(secretBase32),
  }).generate();
}

function auth(token: string): { authorization: string } {
  return { authorization: `Bearer ${token}` };
}

describe('Authentication and tenancy flows', () => {
  let postgres: StartedPostgreSqlContainer | undefined;
  let redis: StartedRedisContainer | undefined;
  let app: NestFastifyApplication | undefined;
  let migrationPool: Pool | undefined;

  beforeAll(async () => {
    postgres = await new PostgreSqlContainer('postgres:17-alpine')
      .withUsername(migratorUser)
      .withPassword(migratorPassword)
      .withDatabase(databaseName)
      .withEnvironment({ APP_DB_USER: appUser, APP_DB_PASSWORD: appPassword })
      .withCopyFilesToContainer([
        {
          source: resolve(process.cwd(), '../../infra/docker/postgres/init/001-roles.sh'),
          target: '/docker-entrypoint-initdb.d/001-roles.sh',
          mode: 0o644,
        },
      ])
      .start();
    redis = await new RedisContainer('redis:7-alpine').start();

    migrationPool = new Pool({ connectionString: postgres.getConnectionUri() });
    await migrate(drizzle(migrationPool), {
      migrationsFolder: resolve(process.cwd(), 'drizzle'),
    });

    const config: AppConfig = loadConfig({
      NODE_ENV: 'test',
      LOG_LEVEL: 'silent',
      DATABASE_URL: appConnectionUri(postgres),
      REDIS_URL: redis.getConnectionUrl(),
    });
    const moduleRef = await Test.createTestingModule({ imports: [AppModule] })
      .overrideProvider(APP_CONFIG)
      .useValue(config)
      .compile();

    app = moduleRef.createNestApplication<NestFastifyApplication>(createFastifyAdapter(), {
      logger: false,
    });
    await configureApplication(app);
    await app.init();
    await app.getHttpAdapter().getInstance().ready();
  }, 180_000);

  afterAll(async () => {
    if (app !== undefined) {
      await app.close();
    }
    await migrationPool?.end();
    await redis?.stop();
    await postgres?.stop();
  }, 120_000);

  async function register(
    email = `owner-${randomUUID()}@example.test`,
    organizationName = 'Northpeak Studio',
  ) {
    const response = await app!.inject({
      method: 'POST',
      url: '/v1/auth/register',
      payload: {
        email,
        password,
        fullName: 'Owner Person',
        organizationName,
        device: device(),
      },
    });
    expect(response.statusCode, response.body).toBe(201);
    return { email, body: JSON.parse(response.body) as SessionBody };
  }

  async function login(email: string): Promise<LoginBody> {
    const response = await app!.inject({
      method: 'POST',
      url: '/v1/auth/login',
      payload: { email, password, device: device() },
    });
    expect(response.statusCode).toBe(200);
    return JSON.parse(response.body) as LoginBody;
  }

  it('registers an owner, guards protected routes and returns memberships', async () => {
    const { body, email } = await register();

    expect(body.organizations).toHaveLength(1);
    expect(body.organizations[0]).toMatchObject({
      name: 'Northpeak Studio',
      role: 'owner',
      status: 'active',
    });
    expect(body.organizations[0]?.permissions).toContain('incident.respond');
    expect(body.activeOrganizationId).toBe(body.organizations[0]?.organizationId);
    expect(body.user.email).toBe(email);
    expect(body.user.mfaEnabled).toBe(false);

    const denied = await app!.inject({ method: 'GET', url: '/v1/me' });
    expect(denied.statusCode).toBe(401);
    expect((JSON.parse(denied.body) as ErrorBody).code).toBe('unauthenticated');

    const me = await app!.inject({
      method: 'GET',
      url: '/v1/me',
      headers: auth(body.accessToken),
    });
    expect(me.statusCode).toBe(200);
    const meBody = JSON.parse(me.body) as { user: UserBody; organizations: MembershipBody[] };
    expect(meBody.user.email).toBe(email);
    expect(meBody.organizations).toHaveLength(1);

    const duplicate = await app!.inject({
      method: 'POST',
      url: '/v1/auth/register',
      payload: {
        email,
        password,
        fullName: 'Second Owner',
        organizationName: 'Duplicate Org',
        device: device(),
      },
    });
    expect(duplicate.statusCode).toBe(409);
    expect((JSON.parse(duplicate.body) as ErrorBody).code).toBe('email_taken');
  });

  it('rejects bad credentials and accepts valid login', async () => {
    const { email } = await register();

    const bad = await app!.inject({
      method: 'POST',
      url: '/v1/auth/login',
      payload: { email, password: 'wrong-password', device: device() },
    });
    expect(bad.statusCode).toBe(401);
    expect((JSON.parse(bad.body) as ErrorBody).code).toBe('invalid_credentials');

    const result = await login(email);
    expect(result.status).toBe('authenticated');
    expect(result.accessToken).toEqual(expect.any(String));
    expect(result.refreshToken).toEqual(expect.any(String));
  });

  it('enrolls MFA, verifies a challenge and consumes recovery codes once', async () => {
    const { body: registered, email } = await register();

    const setup = await app!.inject({
      method: 'POST',
      url: '/v1/auth/mfa/totp/setup',
      headers: auth(registered.accessToken),
    });
    expect(setup.statusCode).toBe(200);
    const setupBody = JSON.parse(setup.body) as {
      setupId: string;
      manualEntryKey: string;
      otpauthUri: string;
    };
    expect(setupBody.otpauthUri).toContain('otpauth://totp/');

    const enable = await app!.inject({
      method: 'POST',
      url: '/v1/auth/mfa/totp/enable',
      headers: auth(registered.accessToken),
      payload: {
        setupId: setupBody.setupId,
        code: totpCode(setupBody.manualEntryKey, email),
      },
    });
    expect(enable.statusCode).toBe(200);
    const enableBody = JSON.parse(enable.body) as {
      enabledAt: string;
      recoveryCodes: { codes: string[] };
    };
    expect(enableBody.recoveryCodes.codes).toHaveLength(10);

    const challenge = await login(email);
    expect(challenge.status).toBe('mfa_required');
    expect(challenge.challengeToken).toEqual(expect.any(String));
    expect(challenge.accessToken).toBeUndefined();

    const verified = await app!.inject({
      method: 'POST',
      url: '/v1/auth/mfa/verify',
      payload: {
        challengeToken: challenge.challengeToken,
        code: totpCode(setupBody.manualEntryKey, email),
      },
    });
    expect(verified.statusCode).toBe(200);
    const verifiedBody = JSON.parse(verified.body) as SessionBody;
    expect(verifiedBody.user.mfaEnabled).toBe(true);

    const recoveryChallenge = await login(email);
    const recovery = await app!.inject({
      method: 'POST',
      url: '/v1/auth/mfa/recovery',
      payload: {
        challengeToken: recoveryChallenge.challengeToken,
        recoveryCode: enableBody.recoveryCodes.codes[0],
      },
    });
    expect(recovery.statusCode).toBe(200);

    const reusedChallenge = await login(email);
    const reused = await app!.inject({
      method: 'POST',
      url: '/v1/auth/mfa/recovery',
      payload: {
        challengeToken: reusedChallenge.challengeToken,
        recoveryCode: enableBody.recoveryCodes.codes[0],
      },
    });
    expect(reused.statusCode).toBe(401);
    expect((JSON.parse(reused.body) as ErrorBody).code).toBe('invalid_recovery_code');
  });

  it('rotates refresh tokens, revokes other sessions and logs out', async () => {
    const { body: first, email } = await register();
    const secondLogin = await login(email);
    const second = {
      accessToken: secondLogin.accessToken!,
      refreshToken: secondLogin.refreshToken!,
    };

    const refreshed = await app!.inject({
      method: 'POST',
      url: '/v1/auth/refresh',
      payload: { refreshToken: first.refreshToken },
    });
    expect(refreshed.statusCode).toBe(200);
    const rotated = JSON.parse(refreshed.body) as { accessToken: string; refreshToken: string };
    expect(rotated.refreshToken).not.toBe(first.refreshToken);

    const grace = await app!.inject({
      method: 'POST',
      url: '/v1/auth/refresh',
      payload: { refreshToken: first.refreshToken },
    });
    expect(grace.statusCode).toBe(200);

    const sessions = await app!.inject({
      method: 'GET',
      url: '/v1/me/sessions',
      headers: auth(second.accessToken),
    });
    expect(sessions.statusCode).toBe(200);
    const sessionsBody = JSON.parse(sessions.body) as {
      items: { id: string; current: boolean; platform: string }[];
    };
    expect(sessionsBody.items).toHaveLength(2);
    expect(sessionsBody.items.filter((item) => item.current)).toHaveLength(1);

    const revokeOthers = await app!.inject({
      method: 'POST',
      url: '/v1/me/sessions/revoke-others',
      headers: auth(second.accessToken),
    });
    expect(revokeOthers.statusCode).toBe(200);
    expect((JSON.parse(revokeOthers.body) as { revokedCount: number }).revokedCount).toBe(1);

    const revokedFirst = await app!.inject({
      method: 'GET',
      url: '/v1/me',
      headers: auth(first.accessToken),
    });
    expect(revokedFirst.statusCode).toBe(401);
    expect((JSON.parse(revokedFirst.body) as ErrorBody).code).toBe('session_expired');

    const stillValid = await app!.inject({
      method: 'GET',
      url: '/v1/me',
      headers: auth(second.accessToken),
    });
    expect(stillValid.statusCode).toBe(200);

    const logout = await app!.inject({
      method: 'POST',
      url: '/v1/auth/logout',
      payload: { refreshToken: second.refreshToken },
    });
    expect(logout.statusCode).toBe(204);

    const afterLogout = await app!.inject({
      method: 'GET',
      url: '/v1/me',
      headers: auth(second.accessToken),
    });
    expect(afterLogout.statusCode).toBe(401);
    expect((JSON.parse(afterLogout.body) as ErrorBody).code).toBe('session_expired');
  });

  it('rejects unknown fields and keeps JWT access tokens out of tampered requests', async () => {
    const { body } = await register();

    const unknownField = await app!.inject({
      method: 'POST',
      url: '/v1/auth/login',
      payload: { email: body.user.email, password, device: device(), extra: true },
    });
    expect(unknownField.statusCode).toBe(400);
    expect((JSON.parse(unknownField.body) as ErrorBody).code).toBe('validation_error');

    const tampered = await app!.inject({
      method: 'GET',
      url: '/v1/me',
      headers: auth(`${body.accessToken}tampered`),
    });
    expect(tampered.statusCode).toBe(401);
    expect((JSON.parse(tampered.body) as ErrorBody).code).toBe('unauthenticated');
  });
});
