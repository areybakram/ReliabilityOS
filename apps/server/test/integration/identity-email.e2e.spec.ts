import 'reflect-metadata';

import { randomUUID } from 'node:crypto';
import { resolve } from 'node:path';

import { PostgreSqlContainer, type StartedPostgreSqlContainer } from '@testcontainers/postgresql';
import { RedisContainer, type StartedRedisContainer } from '@testcontainers/redis';
import type { NestFastifyApplication } from '@nestjs/platform-fastify';
import { Test } from '@nestjs/testing';
import { drizzle } from 'drizzle-orm/node-postgres';
import { migrate } from 'drizzle-orm/node-postgres/migrator';
import { Pool } from 'pg';
import { afterAll, beforeAll, describe, expect, it } from 'vitest';

import { AppModule } from '../../src/app/app.module';
import { APP_CLOCK, type Clock } from '../../src/platform/clock/clock';
import { APP_CONFIG, loadConfig, type AppConfig } from '../../src/platform/config/config';
import {
  EMAIL_SENDER,
  EmailSendError,
  type EmailMessage,
  type EmailSender,
} from '../../src/platform/email/email';
import { configureApplication } from '../../src/platform/http/configure-application';
import { createFastifyAdapter } from '../../src/platform/http/fastify-adapter';
import { OutboxRelayService } from '../../src/platform/outbox/outbox-relay.service';

const migratorUser = 'reliabilityos_migrator';
const migratorPassword = 'local_migrator_password';
const appUser = 'reliabilityos_app';
const appPassword = 'local_app_password';
const databaseName = 'reliabilityos';
const password = 'Correct-Horse-Battery-9';
const newPassword = 'Another-Correct-Horse-10';

interface Device {
  installationId: string;
  platform: 'android' | 'ios';
  deviceName: string;
  osVersion: string;
  appVersion: string;
}

interface ErrorBody {
  code: string;
  details?: { retryAfterSeconds?: number };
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
  refreshToken: string;
  user: { id: string; email: string; fullName: string };
  organizations: MembershipBody[];
  activeOrganizationId: string | null;
}

interface InvitationBody {
  id: string;
  email: string;
  role: string;
  status: string;
  expiresAt: string;
}

class FakeEmailSender implements EmailSender {
  readonly messages: EmailMessage[] = [];
  readonly failures: EmailSendError[] = [];

  send(message: EmailMessage): Promise<{ provider: 'resend'; messageId: string }> {
    const failure = this.failures.shift();
    if (failure !== undefined) {
      return Promise.reject(failure);
    }
    this.messages.push(message);
    return Promise.resolve({
      provider: 'resend' as const,
      messageId: `fake-${this.messages.length}`,
    });
  }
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

function auth(token: string): { authorization: string } {
  return { authorization: `Bearer ${token}` };
}

function tokenFromLink(link: string): string {
  const token = new URL(link).searchParams.get('token');
  if (token === null) {
    throw new Error('Email link did not contain a token');
  }
  return token;
}

describe('Stage B invitations, password reset, outbox, rate limits and audit', () => {
  let postgres: StartedPostgreSqlContainer | undefined;
  let redis: StartedRedisContainer | undefined;
  let app: NestFastifyApplication | undefined;
  let migrationPool: Pool | undefined;
  const fakeEmail = new FakeEmailSender();
  let now = new Date('2027-01-10T10:00:00.000Z');
  const clock: Clock = { now: () => now };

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
      LOGIN_RATE_LIMIT_MAX_ATTEMPTS: '3',
      LOGIN_RATE_LIMIT_WINDOW_SECONDS: '60',
      LOGIN_RATE_LIMIT_IP_MAX_ATTEMPTS: '1000',
      FORGOT_RATE_LIMIT_MAX_ATTEMPTS: '3',
      OUTBOX_RETRY_BASE_DELAY_SECONDS: '30',
    });
    const moduleRef = await Test.createTestingModule({ imports: [AppModule] })
      .overrideProvider(APP_CONFIG)
      .useValue(config)
      .overrideProvider(APP_CLOCK)
      .useValue(clock)
      .overrideProvider(EMAIL_SENDER)
      .useValue(fakeEmail)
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

  async function login(email: string, loginPassword = password): Promise<SessionBody> {
    const response = await app!.inject({
      method: 'POST',
      url: '/v1/auth/login',
      payload: { email, password: loginPassword, device: device() },
    });
    expect(response.statusCode, response.body).toBe(200);
    return JSON.parse(response.body) as SessionBody;
  }

  async function createInvitation(
    owner: SessionBody,
    orgId: string,
    email: string,
    role = 'responder',
  ) {
    const response = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/invitations`,
      headers: auth(owner.accessToken),
      payload: { email, role },
    });
    expect(response.statusCode, response.body).toBe(201);
    return JSON.parse(response.body) as InvitationBody;
  }

  async function latestOutboxPayloadFor(email: string): Promise<{
    id: string;
    topic: string;
    payload: Record<string, unknown>;
    published_at: Date | null;
    attempts: number;
    dead_lettered_at: Date | null;
  }> {
    const result = await migrationPool!.query<{
      id: string;
      topic: string;
      payload: Record<string, unknown>;
      published_at: Date | null;
      attempts: number;
      dead_lettered_at: Date | null;
    }>(
      `select id, topic, payload, published_at, attempts, dead_lettered_at
         from outbox_messages
        where payload->>'to' = $1
        order by created_at desc, id desc
        limit 1`,
      [email],
    );
    const row = result.rows[0];
    if (row === undefined) {
      throw new Error(`No outbox message found for ${email}`);
    }
    return row;
  }

  it('creates, previews and accepts an invitation and sends email through the outbox', async () => {
    const { body: owner } = await register();
    const orgId = owner.organizations[0]!.organizationId;
    const invitedEmail = `invitee-${randomUUID()}@example.test`;

    const invitation = await createInvitation(owner, orgId, invitedEmail, 'responder');
    expect(invitation.status).toBe('pending');
    expect(invitation.role).toBe('responder');

    const outbox = await latestOutboxPayloadFor(invitedEmail);
    expect(outbox.topic).toBe('email.send');
    expect(outbox.published_at).toBeNull();
    expect(JSON.stringify(outbox.payload)).toContain('Northpeak Studio');
    const token = tokenFromLink(String(outbox.payload.text).match(/https?:\/\/\S+/)?.[0] ?? '');

    const preview = await app!.inject({
      method: 'GET',
      url: `/v1/auth/invitations/${token}`,
    });
    expect(preview.statusCode, preview.body).toBe(200);
    expect(JSON.parse(preview.body)).toMatchObject({
      organizationName: 'Northpeak Studio',
      inviterName: 'Owner Person',
      email: invitedEmail,
      role: 'responder',
    });

    const accepted = await app!.inject({
      method: 'POST',
      url: `/v1/auth/invitations/${token}/accept`,
      payload: {
        fullName: 'New Responder',
        password,
        device: device(),
      },
    });
    expect(accepted.statusCode, accepted.body).toBe(200);
    const session = JSON.parse(accepted.body) as SessionBody;
    expect(session.user.email).toBe(invitedEmail);
    expect(session.activeOrganizationId).toBe(orgId);
    expect(session.organizations.find((org) => org.organizationId === orgId)).toMatchObject({
      role: 'responder',
      status: 'active',
    });

    const me = await app!.inject({
      method: 'GET',
      url: '/v1/me',
      headers: auth(session.accessToken),
    });
    expect(me.statusCode).toBe(200);

    const acceptedCount = await migrationPool!.query<{ accepted_at: Date | null }>(
      `select accepted_at from invitations where id = $1`,
      [invitation.id],
    );
    expect(acceptedCount.rows[0]?.accepted_at).not.toBeNull();

    const duplicate = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/invitations`,
      headers: auth(owner.accessToken),
      payload: { email: invitedEmail, role: 'responder' },
    });
    expect(duplicate.statusCode).toBe(409);
    expect((JSON.parse(duplicate.body) as ErrorBody).code).toBe('already_member');
    expect(fakeEmail.messages).toHaveLength(0);
  });

  it('enforces invitation permissions, duplicate pending invitations and cross-tenant access', async () => {
    const { body: owner } = await register();
    const orgId = owner.organizations[0]!.organizationId;
    const inviterEmail = `invitee-${randomUUID()}@example.test`;

    await createInvitation(owner, orgId, inviterEmail, 'admin');
    const duplicate = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/invitations`,
      headers: auth(owner.accessToken),
      payload: { email: inviterEmail, role: 'responder' },
    });
    expect(duplicate.statusCode).toBe(409);
    expect((JSON.parse(duplicate.body) as ErrorBody).code).toBe('invitation_exists');

    const { body: outsider } = await register();
    const outsiderAttempt = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/invitations`,
      headers: auth(outsider.accessToken),
      payload: { email: `other-${randomUUID()}@example.test`, role: 'responder' },
    });
    expect(outsiderAttempt.statusCode).toBe(403);
    expect((JSON.parse(outsiderAttempt.body) as ErrorBody).code).toBe('access_removed');

    const previewOutbox = await latestOutboxPayloadFor(inviterEmail);
    const token = tokenFromLink(
      String(previewOutbox.payload.text).match(/https?:\/\/\S+/)?.[0] ?? '',
    );
    const adminAccepted = await app!.inject({
      method: 'POST',
      url: `/v1/auth/invitations/${token}/accept`,
      payload: { fullName: 'Invited Admin', password, device: device() },
    });
    expect(adminAccepted.statusCode, adminAccepted.body).toBe(200);
    const admin = JSON.parse(adminAccepted.body) as SessionBody;

    const adminOwnerAttempt = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/invitations`,
      headers: auth(admin.accessToken),
      payload: { email: `owner2-${randomUUID()}@example.test`, role: 'owner' },
    });
    expect(adminOwnerAttempt.statusCode).toBe(403);
    expect((JSON.parse(adminOwnerAttempt.body) as ErrorBody).code).toBe('forbidden');

    const adminResponder = await createInvitation(
      admin,
      orgId,
      `responder2-${randomUUID()}@example.test`,
      'responder',
    );
    expect(adminResponder.role).toBe('responder');

    const crossTenantRevoke = await app!.inject({
      method: 'DELETE',
      url: `/v1/orgs/${orgId}/invitations/${adminResponder.id}`,
      headers: auth(outsider.accessToken),
    });
    expect(crossTenantRevoke.statusCode).toBe(403);
    expect((JSON.parse(crossTenantRevoke.body) as ErrorBody).code).toBe('access_removed');
  });

  it('revokes and expires invitations', async () => {
    const { body: owner } = await register();
    const orgId = owner.organizations[0]!.organizationId;
    const email = `expiring-${randomUUID()}@example.test`;
    const invitation = await createInvitation(owner, orgId, email);
    const revokedOutbox = await latestOutboxPayloadFor(email);
    const revokedToken = tokenFromLink(
      String(revokedOutbox.payload.text).match(/https?:\/\/\S+/)?.[0] ?? '',
    );

    const revoke = await app!.inject({
      method: 'DELETE',
      url: `/v1/orgs/${orgId}/invitations/${invitation.id}`,
      headers: auth(owner.accessToken),
    });
    expect(revoke.statusCode).toBe(204);

    const revokedPreview = await app!.inject({
      method: 'GET',
      url: `/v1/auth/invitations/${revokedToken}`,
    });
    expect(revokedPreview.statusCode).toBe(410);
    expect((JSON.parse(revokedPreview.body) as ErrorBody).code).toBe('invitation_expired');

    const revokedAccept = await app!.inject({
      method: 'POST',
      url: `/v1/auth/invitations/${revokedToken}/accept`,
      payload: { fullName: 'Revoked User', password, device: device() },
    });
    expect(revokedAccept.statusCode).toBe(410);

    const revokedAgain = await app!.inject({
      method: 'DELETE',
      url: `/v1/orgs/${orgId}/invitations/${invitation.id}`,
      headers: auth(owner.accessToken),
    });
    expect(revokedAgain.statusCode).toBe(404);

    const expiringEmail = `expiring2-${randomUUID()}@example.test`;
    const expiring = await createInvitation(owner, orgId, expiringEmail);
    const outbox = await latestOutboxPayloadFor(expiringEmail);
    const token = tokenFromLink(String(outbox.payload.text).match(/https?:\/\/\S+/)?.[0] ?? '');
    expect(token).toContain('inv_');

    now = new Date(now.getTime() + 73 * 3600 * 1000);
    const expiredPreview = await app!.inject({
      method: 'GET',
      url: `/v1/auth/invitations/${token}`,
    });
    expect(expiredPreview.statusCode).toBe(410);
    expect((JSON.parse(expiredPreview.body) as ErrorBody).code).toBe('invitation_expired');
    const expiredAccept = await app!.inject({
      method: 'POST',
      url: `/v1/auth/invitations/${token}/accept`,
      payload: { fullName: 'Too Late', password, device: device() },
    });
    expect(expiredAccept.statusCode).toBe(410);
    expect((JSON.parse(expiredAccept.body) as ErrorBody).code).toBe('invitation_expired');
    expect(expiring.id).toBeDefined();
  });

  it('links an existing account only with its current password', async () => {
    const { body: existing, email } = await register();
    const { body: otherOwner } = await register();
    const otherOrgId = otherOwner.organizations[0]!.organizationId;
    const invitation = await createInvitation(otherOwner, otherOrgId, email, 'observer');
    const outbox = await latestOutboxPayloadFor(email);
    const token = tokenFromLink(String(outbox.payload.text).match(/https?:\/\/\S+/)?.[0] ?? '');
    expect(invitation.id).toBeDefined();

    const wrongPassword = await app!.inject({
      method: 'POST',
      url: `/v1/auth/invitations/${token}/accept`,
      payload: { fullName: 'Ignored', password: 'Wrong-Horse-Battery-11', device: device() },
    });
    expect(wrongPassword.statusCode).toBe(401);
    expect((JSON.parse(wrongPassword.body) as ErrorBody).code).toBe('invalid_credentials');

    const accepted = await app!.inject({
      method: 'POST',
      url: `/v1/auth/invitations/${token}/accept`,
      payload: { fullName: 'Ignored', password, device: device() },
    });
    expect(accepted.statusCode, accepted.body).toBe(200);
    const session = JSON.parse(accepted.body) as SessionBody;
    expect(session.user.id).toBe(existing.user.id);
    expect(session.organizations).toHaveLength(2);
    expect(session.activeOrganizationId).toBe(otherOrgId);
    expect(session.organizations.find((org) => org.organizationId === otherOrgId)?.role).toBe(
      'observer',
    );
  });

  it('resets a password with a single-use expiring token and revokes sessions', async () => {
    const { body: owner, email } = await register();
    const before = await migrationPool!.query<{ count: number }>(
      `select count(*)::int as count from outbox_messages where payload->>'to' = $1`,
      [email],
    );

    const unknown = await app!.inject({
      method: 'POST',
      url: '/v1/auth/password/forgot',
      payload: { email: `unknown-${randomUUID()}@example.test` },
    });
    expect(unknown.statusCode).toBe(202);

    const forgot = await app!.inject({
      method: 'POST',
      url: '/v1/auth/password/forgot',
      payload: { email },
    });
    expect(forgot.statusCode).toBe(202);
    const outbox = await latestOutboxPayloadFor(email);
    const after = await migrationPool!.query<{ count: number }>(
      `select count(*)::int as count from outbox_messages where payload->>'to' = $1`,
      [email],
    );
    expect(after.rows[0]?.count).toBe((before.rows[0]?.count ?? 0) + 1);
    const token = tokenFromLink(String(outbox.payload.text).match(/https?:\/\/\S+/)?.[0] ?? '');
    expect(token).toContain('pr_');

    const reset = await app!.inject({
      method: 'POST',
      url: '/v1/auth/password/reset',
      payload: { token, newPassword },
    });
    expect(reset.statusCode, reset.body).toBe(204);

    const oldSession = await app!.inject({
      method: 'GET',
      url: '/v1/me',
      headers: auth(owner.accessToken),
    });
    expect(oldSession.statusCode).toBe(401);
    expect((JSON.parse(oldSession.body) as ErrorBody).code).toBe('session_expired');

    const oldRefresh = await app!.inject({
      method: 'POST',
      url: '/v1/auth/refresh',
      payload: { refreshToken: owner.refreshToken },
    });
    expect(oldRefresh.statusCode).toBe(401);

    const oldLogin = await app!.inject({
      method: 'POST',
      url: '/v1/auth/login',
      payload: { email, password, device: device() },
    });
    expect(oldLogin.statusCode).toBe(401);

    const newLogin = await login(email, newPassword);
    expect(newLogin.user.email).toBe(email);

    const reused = await app!.inject({
      method: 'POST',
      url: '/v1/auth/password/reset',
      payload: { token, newPassword: 'Third-Correct-Horse-12' },
    });
    expect(reused.statusCode).toBe(400);
    expect((JSON.parse(reused.body) as ErrorBody).code).toBe('invalid_reset_token');

    const expiringForgot = await app!.inject({
      method: 'POST',
      url: '/v1/auth/password/forgot',
      payload: { email },
    });
    expect(expiringForgot.statusCode).toBe(202);
    const expiringOutbox = await latestOutboxPayloadFor(email);
    const expiringToken = tokenFromLink(
      String(expiringOutbox.payload.text).match(/https?:\/\/\S+/)?.[0] ?? '',
    );
    now = new Date(now.getTime() + 61 * 60 * 1000);
    const expiredReset = await app!.inject({
      method: 'POST',
      url: '/v1/auth/password/reset',
      payload: { token: expiringToken, newPassword: 'Fourth-Correct-Horse-13' },
    });
    expect(expiredReset.statusCode).toBe(400);
    expect((JSON.parse(expiredReset.body) as ErrorBody).code).toBe('invalid_reset_token');
  });

  it('dispatches outbox email with retries, idempotency and dead letters', async () => {
    const relay = app!.get(OutboxRelayService);
    await relay.processAvailable(500);
    fakeEmail.messages.splice(0);

    const { body: owner } = await register();
    const orgId = owner.organizations[0]!.organizationId;
    const email = `outbox-${randomUUID()}@example.test`;
    await createInvitation(owner, orgId, email);
    const outbox = await latestOutboxPayloadFor(email);

    fakeEmail.failures.push(
      new EmailSendError('rate limited', {
        providerCode: 'rate_limit_exceeded',
        retryable: true,
      }),
    );
    const first = await relay.processNext(now);
    expect(first).toEqual({ outcome: 'retry_scheduled', messageId: outbox.id });

    const afterFailure = await migrationPool!.query<{
      published_at: Date | null;
      attempts: number;
      last_error: string | null;
      available_at: Date;
    }>(
      `select published_at, attempts, last_error, available_at
         from outbox_messages where id = $1`,
      [outbox.id],
    );
    expect(afterFailure.rows[0]).toMatchObject({
      published_at: null,
      attempts: 1,
      last_error: 'rate_limit_exceeded',
    });
    expect(fakeEmail.messages).toHaveLength(0);

    const notDue = await relay.processNext(now);
    expect(notDue.outcome).toBe('empty');

    now = new Date(now.getTime() + 31_000);
    const second = await relay.processNext(now);
    expect(second).toEqual({ outcome: 'published', messageId: outbox.id });
    expect(fakeEmail.messages).toHaveLength(1);
    expect(fakeEmail.messages[0]).toMatchObject({
      to: email,
      idempotencyKey: `outbox-${outbox.id}`,
    });

    const afterPublish = await migrationPool!.query<{
      published_at: Date | null;
      payload: Record<string, unknown>;
      attempts: number;
    }>(`select published_at, payload, attempts from outbox_messages where id = $1`, [outbox.id]);
    expect(afterPublish.rows[0]?.published_at).not.toBeNull();
    expect(afterPublish.rows[0]?.payload).toEqual({});
    expect(afterPublish.rows[0]?.attempts).toBe(2);

    const deadEmail = `dead-${randomUUID()}@example.test`;
    await createInvitation(owner, orgId, deadEmail);
    const deadOutbox = await latestOutboxPayloadFor(deadEmail);
    fakeEmail.failures.push(
      new EmailSendError('bad payload', {
        providerCode: 'validation_error',
        retryable: false,
      }),
    );
    const dead = await relay.processNext(now);
    expect(dead).toEqual({ outcome: 'dead_lettered', messageId: deadOutbox.id });
    const afterDead = await migrationPool!.query<{
      dead_lettered_at: Date | null;
      last_error: string | null;
    }>(`select dead_lettered_at, last_error from outbox_messages where id = $1`, [deadOutbox.id]);
    expect(afterDead.rows[0]?.dead_lettered_at).not.toBeNull();
    expect(afterDead.rows[0]?.last_error).toBe('validation_error');
  });

  it('rate limits repeated failed logins', async () => {
    const { email } = await register();
    for (let attempt = 0; attempt < 3; attempt++) {
      const failed = await app!.inject({
        method: 'POST',
        url: '/v1/auth/login',
        payload: { email, password: 'Wrong-Horse-Battery-14', device: device() },
      });
      expect(failed.statusCode).toBe(401);
    }
    const limited = await app!.inject({
      method: 'POST',
      url: '/v1/auth/login',
      payload: { email, password, device: device() },
    });
    expect(limited.statusCode).toBe(429);
    const body = JSON.parse(limited.body) as ErrorBody;
    expect(body.code).toBe('rate_limited');
    expect(body.details?.retryAfterSeconds).toBeGreaterThan(0);

    const other = await register();
    const otherLogin = await login(other.email);
    expect(otherLogin.user.email).toBe(other.email);
  });

  it('persists audit logs for security events without secrets', async () => {
    const { body: owner, email } = await register();
    await app!.inject({
      method: 'POST',
      url: '/v1/auth/login',
      payload: { email, password: 'Wrong-Horse-Battery-15', device: device() },
    });
    await login(email);
    const invitation = await createInvitation(
      owner,
      owner.organizations[0]!.organizationId,
      `audit-${randomUUID()}@example.test`,
    );
    await app!.inject({
      method: 'DELETE',
      url: `/v1/orgs/${owner.organizations[0]!.organizationId}/invitations/${invitation.id}`,
      headers: auth(owner.accessToken),
    });

    const result = await migrationPool!.query<{
      action: string;
      data: Record<string, unknown>;
      actor_user_id: string | null;
    }>(
      `select action, data, actor_user_id
         from audit_logs
        where actor_user_id = $1 or target_id = $1::text
        order by created_at asc`,
      [owner.user.id],
    );
    const actions = result.rows.map((row) => row.action);
    expect(actions).toEqual(
      expect.arrayContaining([
        'auth.registered',
        'auth.login_failed',
        'auth.login_succeeded',
        'invitation.created',
        'invitation.revoked',
      ]),
    );
    const serialized = JSON.stringify(result.rows);
    expect(serialized).not.toContain(password);
  });
});
