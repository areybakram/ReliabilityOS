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
import { EMAIL_SENDER, type EmailMessage, type EmailSender } from '../../src/platform/email/email';
import { configureApplication } from '../../src/platform/http/configure-application';
import { createFastifyAdapter } from '../../src/platform/http/fastify-adapter';
import { OutboxRelayService } from '../../src/platform/outbox/outbox-relay.service';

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

interface ErrorBody {
  code: string;
  details?: { current?: { version: number } };
}

interface MembershipBody {
  organizationId: string;
  name: string;
  role: string;
  permissions: string[];
}

interface SessionBody {
  accessToken: string;
  user: { id: string; email: string };
  organizations: MembershipBody[];
}

interface ClientBody {
  id: string;
  name: string;
  targets: { severity: string; ackMinutes: number; resolveMinutes: number }[];
}

interface ProjectBody {
  id: string;
  clientId: string;
  name: string;
}

interface ServiceBody {
  id: string;
  name: string;
}

interface IntegrationBody {
  id: string;
  endpointId: string;
  endpointPath: string;
  secret: string;
  type: string;
}

interface IncidentBody {
  id: string;
  number: number;
  title: string;
  status: string;
  severity: string;
  version: number;
  acknowledgedAt: string | null;
  resolvedAt: string | null;
  assignee: { id: string; fullName: string } | null;
  acknowledgedBy: { id: string; fullName: string } | null;
  service: { id: string; name: string };
  client: { id: string; name: string };
  ackTarget: { deadlineAt: string; met: boolean | null };
  timelineEvent?: { type: string; note: string | null } | null;
}

class NoopEmailSender implements EmailSender {
  readonly messages: EmailMessage[] = [];
  send(message: EmailMessage): Promise<{ provider: 'resend'; messageId: string }> {
    this.messages.push(message);
    return Promise.resolve({ provider: 'resend', messageId: `noop-${this.messages.length}` });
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

function actionHeaders(
  token: string,
  version: number,
  idempotencyKey = `key-${randomUUID()}`,
): Record<string, string> {
  return {
    authorization: `Bearer ${token}`,
    'if-match': String(version),
    'idempotency-key': idempotencyKey,
  };
}

describe('Stage C catalog, ingestion and incident core', () => {
  let postgres: StartedPostgreSqlContainer | undefined;
  let redis: StartedRedisContainer | undefined;
  let app: NestFastifyApplication | undefined;
  let migrationPool: Pool | undefined;
  const fakeEmail = new NoopEmailSender();
  let now = new Date('2027-02-01T10:00:00.000Z');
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
      LOGIN_RATE_LIMIT_IP_MAX_ATTEMPTS: '1000',
      INGEST_RATE_LIMIT_PER_MINUTE: '1000',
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

  async function createCatalog(owner: SessionBody) {
    const orgId = owner.organizations[0]!.organizationId;
    const clientResponse = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/clients`,
      headers: auth(owner.accessToken),
      payload: {
        name: 'Kiryana Mart',
        targets: [
          { severity: 'SEV1', ackMinutes: 5, resolveMinutes: 60 },
          { severity: 'SEV2', ackMinutes: 15, resolveMinutes: 240 },
          { severity: 'SEV3', ackMinutes: 60, resolveMinutes: 1440 },
          { severity: 'SEV4', ackMinutes: 240, resolveMinutes: 4320 },
        ],
      },
    });
    expect(clientResponse.statusCode, clientResponse.body).toBe(201);
    const client = JSON.parse(clientResponse.body) as ClientBody;

    const projectResponse = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/projects`,
      headers: auth(owner.accessToken),
      payload: { clientId: client.id, name: 'Payments' },
    });
    expect(projectResponse.statusCode, projectResponse.body).toBe(201);
    const project = JSON.parse(projectResponse.body) as ProjectBody;

    async function createService(name: string, autoResolve = false) {
      const response = await app!.inject({
        method: 'POST',
        url: `/v1/orgs/${orgId}/services`,
        headers: auth(owner.accessToken),
        payload: {
          clientId: client.id,
          projectId: project.id,
          name,
          description: `${name} service`,
          type: 'api',
          criticality: 'critical',
          ownerTeam: 'Platform team',
          environment: 'production',
          repositoryUrl: 'https://example.test/repo',
          dashboardUrl: 'https://example.test/dashboard',
          runbookUrl: 'https://example.test/runbook',
          autoResolve,
        },
      });
      expect(response.statusCode, response.body).toBe(201);
      return JSON.parse(response.body) as ServiceBody;
    }

    const primary = await createService('payments-api', true);
    const secondary = await createService('media-worker', false);
    const third = await createService('patient-portal', false);
    return { orgId, client, project, primary, secondary, third };
  }

  async function createIntegration(
    owner: SessionBody,
    orgId: string,
    name: string,
    type: string,
    defaultServiceId: string,
  ): Promise<IntegrationBody> {
    const response = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/integrations`,
      headers: auth(owner.accessToken),
      payload: { name, type, defaultServiceId },
    });
    expect(response.statusCode, response.body).toBe(201);
    return JSON.parse(response.body) as IntegrationBody;
  }

  async function ingest(
    endpointId: string,
    secret: string,
    payload: unknown,
    contentType = 'application/json',
  ) {
    return app!.inject({
      method: 'POST',
      url: `/v1/ingest/${endpointId}`,
      headers: {
        authorization: `Bearer ${secret}`,
        'content-type': contentType,
      },
      payload: payload as Record<string, unknown>,
    });
  }

  async function drainOutbox() {
    const relay = app!.get(OutboxRelayService);
    await relay.processAvailable(500);
  }

  it('manages clients, projects, services, dependencies, archive and permissions', async () => {
    const { body: owner } = await register();
    const { orgId, client, project, primary, secondary, third } = await createCatalog(owner);

    const list = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/services`,
      headers: auth(owner.accessToken),
    });
    expect(list.statusCode, list.body).toBe(200);
    const listBody = JSON.parse(list.body) as {
      summary: {
        totalServices: number;
        clientCount: number;
        noOpenIncident: number;
        openBySeverity: Record<string, number>;
      };
      items: { id: string; name: string; openIncident: unknown }[];
    };
    expect(listBody.summary.totalServices).toBe(3);
    expect(listBody.summary.clientCount).toBe(1);
    expect(listBody.summary.noOpenIncident).toBe(3);
    expect(listBody.items.map((item) => item.name)).toEqual(
      expect.arrayContaining(['payments-api', 'media-worker', 'patient-portal']),
    );

    const deps = await app!.inject({
      method: 'PUT',
      url: `/v1/orgs/${orgId}/services/${primary.id}/dependencies`,
      headers: auth(owner.accessToken),
      payload: { dependsOnServiceIds: [secondary.id, third.id] },
    });
    expect(deps.statusCode, deps.body).toBe(200);
    const cyclic = await app!.inject({
      method: 'PUT',
      url: `/v1/orgs/${orgId}/services/${secondary.id}/dependencies`,
      headers: auth(owner.accessToken),
      payload: { dependsOnServiceIds: [primary.id] },
    });
    expect(cyclic.statusCode).toBe(200);
    const selfDependency = await app!.inject({
      method: 'PUT',
      url: `/v1/orgs/${orgId}/services/${primary.id}/dependencies`,
      headers: auth(owner.accessToken),
      payload: { dependsOnServiceIds: [primary.id] },
    });
    expect(selfDependency.statusCode).toBe(409);
    expect((JSON.parse(selfDependency.body) as ErrorBody).code).toBe('self_dependency');

    const detail = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/services/${primary.id}`,
      headers: auth(owner.accessToken),
    });
    expect(detail.statusCode, detail.body).toBe(200);
    const detailBody = JSON.parse(detail.body) as {
      dependencies: { id: string; direction: string }[];
      client: { name: string };
      project: { name: string };
      links: { runbook: string };
      escalationPolicy: null;
      openIncidents: unknown[];
    };
    expect(detailBody.client.name).toBe('Kiryana Mart');
    expect(detailBody.project.name).toBe('Payments');
    expect(detailBody.links.runbook).toBe('https://example.test/runbook');
    expect(detailBody.escalationPolicy).toBeNull();
    expect(detailBody.dependencies.map((dep) => dep.id)).toEqual(
      expect.arrayContaining([secondary.id, third.id]),
    );
    expect(detailBody.openIncidents).toEqual([]);

    const clientDetail = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/clients/${client.id}`,
      headers: auth(owner.accessToken),
    });
    expect(clientDetail.statusCode, clientDetail.body).toBe(200);
    const clientBody = JSON.parse(clientDetail.body) as {
      projectCount: number;
      serviceCount: number;
      targets: unknown[];
      targetsMet: { total: number; percent: number };
      report: null;
    };
    expect(clientBody.projectCount).toBe(1);
    expect(clientBody.serviceCount).toBe(3);
    expect(clientBody.targets).toHaveLength(4);
    expect(clientBody.targetsMet.total).toBe(0);
    expect(clientBody.report).toBeNull();

    const archive = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/services/${third.id}/archive`,
      headers: auth(owner.accessToken),
    });
    expect(archive.statusCode, archive.body).toBe(200);
    expect((JSON.parse(archive.body) as { archived: boolean }).archived).toBe(true);

    const archivedList = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/services?archived=true`,
      headers: auth(owner.accessToken),
    });
    expect(archivedList.statusCode).toBe(200);
    const archivedItems = JSON.parse(archivedList.body) as { items: { id: string }[] };
    expect(archivedItems.items.map((item) => item.id)).toEqual([third.id]);

    const { body: outsider } = await register();
    const crossTenant = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/services`,
      headers: auth(outsider.accessToken),
    });
    expect(crossTenant.statusCode).toBe(403);
    expect((JSON.parse(crossTenant.body) as ErrorBody).code).toBe('access_removed');

    const invitationEmail = `responder-${randomUUID()}@example.test`;
    const inviteResponse = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/invitations`,
      headers: auth(owner.accessToken),
      payload: { email: invitationEmail, role: 'responder' },
    });
    expect(inviteResponse.statusCode, inviteResponse.body).toBe(201);
    const outbox = await migrationPool!.query<{ payload: { text?: string } }>(
      `select payload from outbox_messages
        where payload->>'to' = $1 order by created_at desc limit 1`,
      [invitationEmail],
    );
    const link = /https?:\/\/\S+/.exec(String(outbox.rows[0]?.payload.text))?.[0] ?? '';
    const inviteToken = new URL(link).searchParams.get('token');
    const accepted = await app!.inject({
      method: 'POST',
      url: `/v1/auth/invitations/${inviteToken}/accept`,
      payload: { fullName: 'Responder Person', password, device: device() },
    });
    expect(accepted.statusCode, accepted.body).toBe(200);
    const responder = JSON.parse(accepted.body) as SessionBody;

    const responderRead = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/services`,
      headers: auth(responder.accessToken),
    });
    expect(responderRead.statusCode).toBe(200);
    const responderWrite = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/clients`,
      headers: auth(responder.accessToken),
      payload: { name: 'Forbidden Client' },
    });
    expect(responderWrite.statusCode).toBe(403);
    expect((JSON.parse(responderWrite.body) as ErrorBody).code).toBe('forbidden');
    expect(project.name).toBe('Payments');
  });

  it('creates, rotates, tests integrations and rejects bad ingestion input', async () => {
    const { body: owner } = await register();
    const { orgId, primary } = await createCatalog(owner);
    const { body: outsider } = await register();

    const integration = await createIntegration(
      owner,
      orgId,
      'Generic Webhook',
      'generic',
      primary.id,
    );
    expect(integration.endpointPath).toBe(`/v1/ingest/${integration.endpointId}`);
    expect(integration.secret).toMatch(/^int_/);

    const list = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/integrations`,
      headers: auth(owner.accessToken),
    });
    expect(list.statusCode).toBe(200);
    expect(list.body).not.toContain(integration.secret);

    const rotated = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/integrations/${integration.id}/rotate-secret`,
      headers: auth(owner.accessToken),
    });
    expect(rotated.statusCode, rotated.body).toBe(200);
    const rotatedBody = JSON.parse(rotated.body) as IntegrationBody;
    expect(rotatedBody.secret).not.toBe(integration.secret);

    const oldSecret = await ingest(integration.endpointId, integration.secret, {
      title: 'Old secret',
      status: 'firing',
    });
    expect(oldSecret.statusCode).toBe(401);
    expect((JSON.parse(oldSecret.body) as ErrorBody).code).toBe('invalid_integration');

    const wrongType = await app!.inject({
      method: 'POST',
      url: `/v1/ingest/${integration.endpointId}`,
      headers: {
        authorization: `Bearer ${rotatedBody.secret}`,
        'content-type': 'text/plain',
      },
      payload: 'not json',
    });
    expect(wrongType.statusCode).toBe(415);

    const malformed = await ingest(integration.endpointId, rotatedBody.secret, {
      status: 'firing',
    });
    expect(malformed.statusCode).toBe(400);
    expect((JSON.parse(malformed.body) as ErrorBody).code).toBe('malformed_event');

    const tooDeep = await ingest(integration.endpointId, rotatedBody.secret, {
      title: 'Deep',
      status: 'firing',
      extra: {
        a: {
          b: {
            c: {
              d: {
                e: {
                  f: { g: { h: { i: { j: { k: { l: { m: { n: { o: { p: { q: 1 } } } } } } } } } } },
                },
              },
            },
          },
        },
      },
    });
    expect(tooDeep.statusCode).toBe(400);
    expect((JSON.parse(tooDeep.body) as ErrorBody).code).toBe('invalid_event');

    const testEvent = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/integrations/${integration.id}/test`,
      headers: auth(owner.accessToken),
    });
    expect(testEvent.statusCode, testEvent.body).toBe(202);
    await drainOutbox();
    const incidents = await migrationPool!.query<{ count: number }>(
      `select count(*)::int as count from incidents where org_id = $1`,
      [orgId],
    );
    expect(incidents.rows[0]?.count).toBe(0);
    const testAlerts = await migrationPool!.query<{ count: number }>(
      `select count(*)::int as count from alerts where org_id = $1 and is_test = true`,
      [orgId],
    );
    expect(testAlerts.rows[0]?.count).toBe(1);

    const outsiderTest = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/integrations/${integration.id}/test`,
      headers: auth(outsider.accessToken),
    });
    expect(outsiderTest.statusCode).toBe(403);
  });

  it('ingests generic, Alertmanager and Uptime Kuma alerts durably with dedup, resolve and auto-resolve', async () => {
    const { body: owner } = await register();
    const { orgId, primary, secondary } = await createCatalog(owner);

    const generic = await createIntegration(owner, orgId, 'Generic', 'generic', primary.id);
    const genericPayload = {
      title: 'Checkout payments failing',
      description: 'HTTP 502 for checkout',
      status: 'firing',
      severity: 'SEV1',
      externalId: 'checkout-1',
      serviceKey: null,
      environment: 'production',
      startedAt: now.toISOString(),
      labels: { team: 'payments' },
    };
    const first = await ingest(generic.endpointId, generic.secret, genericPayload);
    expect(first.statusCode, first.body).toBe(202);
    const firstBody = JSON.parse(first.body) as {
      accepted: boolean;
      eventId: string;
      duplicate: boolean;
    };
    expect(firstBody.accepted).toBe(true);
    expect(firstBody.duplicate).toBe(false);
    const duplicate = await ingest(generic.endpointId, generic.secret, genericPayload);
    expect(duplicate.statusCode).toBe(202);
    const duplicateBody = JSON.parse(duplicate.body) as { eventId: string; duplicate: boolean };
    expect(duplicateBody.duplicate).toBe(true);
    expect(duplicateBody.eventId).toBe(firstBody.eventId);

    const pending = await migrationPool!.query<{ state: string }>(
      `select state from raw_events where id = $1`,
      [firstBody.eventId],
    );
    expect(pending.rows[0]?.state).toBe('pending');
    const receipts = await migrationPool!.query<{ count: number }>(
      `select count(*)::int as count from event_receipts where org_id = $1 and integration_id = $2`,
      [orgId, generic.id],
    );
    expect(receipts.rows[0]?.count).toBe(1);

    await drainOutbox();
    const processed = await migrationPool!.query<{ state: string; processed_at: Date | null }>(
      `select state, processed_at from raw_events where id = $1`,
      [firstBody.eventId],
    );
    expect(processed.rows[0]?.state).toBe('processed');
    expect(processed.rows[0]?.processed_at).not.toBeNull();

    const incidents = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents`,
      headers: auth(owner.accessToken),
    });
    expect(incidents.statusCode, incidents.body).toBe(200);
    const incidentsBody = JSON.parse(incidents.body) as { items: IncidentBody[] };
    expect(incidentsBody.items).toHaveLength(1);
    const created = incidentsBody.items[0]!;
    expect(created).toMatchObject({
      number: 1,
      title: 'Checkout payments failing',
      status: 'triggered',
      severity: 'SEV1',
      service: { id: primary.id, name: 'payments-api' },
      client: { name: 'Kiryana Mart' },
    });

    const detail = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents/${created.id}`,
      headers: auth(owner.accessToken),
    });
    expect(detail.statusCode, detail.body).toBe(200);
    const detailBody = JSON.parse(detail.body) as IncidentBody & {
      description: string;
      createdByType: string;
    };
    expect(detailBody.description).toBe('HTTP 502 for checkout');
    expect(detailBody.createdByType).toBe('alert');
    expect(detailBody.ackTarget.deadlineAt).toBeTypeOf('string');

    const linkedAlerts = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/alerts`,
      headers: auth(owner.accessToken),
    });
    expect(linkedAlerts.statusCode, linkedAlerts.body).toBe(200);
    const alertsBody = JSON.parse(linkedAlerts.body) as { items: { id: string; count: number }[] };
    expect(alertsBody.items).toHaveLength(1);
    expect(alertsBody.items[0]?.count).toBe(1);
    const alertId = alertsBody.items[0]!.id;

    const alertDetail = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/alerts/${alertId}`,
      headers: auth(owner.accessToken),
    });
    expect(alertDetail.statusCode, alertDetail.body).toBe(200);
    const alertDetailBody = JSON.parse(alertDetail.body) as {
      labels: Record<string, string>;
      occurrences: { total: number };
    };
    expect(alertDetailBody.labels.team).toBe('payments');
    expect(alertDetailBody.occurrences.total).toBe(1);

    const series = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/alert-series`,
      headers: auth(owner.accessToken),
    });
    expect(series.statusCode, series.body).toBe(200);
    expect((JSON.parse(series.body) as { total: number }).total).toBe(1);

    const resolvePayload = {
      ...genericPayload,
      status: 'resolved',
      endedAt: now.toISOString(),
    };
    const resolved = await ingest(generic.endpointId, generic.secret, resolvePayload);
    expect(resolved.statusCode).toBe(202);
    await drainOutbox();
    const afterResolve = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents/${created.id}`,
      headers: auth(owner.accessToken),
    });
    expect(afterResolve.statusCode).toBe(200);
    expect((JSON.parse(afterResolve.body) as IncidentBody).status).toBe('resolved');

    // Prometheus Alertmanager adapter with severity mapping.
    now = new Date(now.getTime() + 60_000);
    const alertmanager = await createIntegration(
      owner,
      orgId,
      'Alertmanager',
      'alertmanager',
      secondary.id,
    );
    const amPayload = {
      alerts: [
        {
          status: 'firing',
          labels: {
            alertname: 'HighErrorRate',
            severity: 'critical',
            service: 'media-worker',
            environment: 'production',
          },
          annotations: { summary: 'API error rate above 5%', description: '5xx rate high' },
          startsAt: now.toISOString(),
          fingerprint: 'am-fp-1',
          generatorURL: 'https://prometheus.example.test/graph',
        },
      ],
    };
    const am = await ingest(alertmanager.endpointId, alertmanager.secret, amPayload);
    expect(am.statusCode, am.body).toBe(202);
    await drainOutbox();
    const amIncidents = await migrationPool!.query<{
      title: string;
      severity: string;
      service_id: string;
    }>(
      `select title, severity, service_id from incidents
        where org_id = $1 and integration_id = $2`,
      [orgId, alertmanager.id],
    );
    expect(amIncidents.rows[0]).toEqual({
      title: 'API error rate above 5%',
      severity: 'SEV1',
      service_id: secondary.id,
    });

    // Uptime Kuma adapter: firing then resolved auto-resolves a service with autoResolve=true.
    now = new Date(now.getTime() + 60_000);
    const kuma = await createIntegration(owner, orgId, 'Uptime Kuma', 'uptime_kuma', primary.id);
    const kumaFiring = {
      monitor: { id: 'mon-1', name: 'patient-portal', url: 'https://portal.example.test' },
      heartbeat: { status: 0, msg: 'connection refused', time: now.toISOString() },
    };
    const kumaUp = await ingest(kuma.endpointId, kuma.secret, kumaFiring);
    expect(kumaUp.statusCode).toBe(202);
    await drainOutbox();
    const kumaIncidentRows = await migrationPool!.query<{
      id: string;
      status: string;
      dedup_key: string | null;
    }>(
      `select id, status, dedup_key from incidents
        where org_id = $1 and integration_id = $2`,
      [orgId, kuma.id],
    );
    expect(kumaIncidentRows.rows[0]?.status).toBe('triggered');
    const kumaIncidentId = kumaIncidentRows.rows[0]!.id;
    now = new Date(now.getTime() + 60_000);
    const kumaResolved = await ingest(kuma.endpointId, kuma.secret, {
      ...kumaFiring,
      heartbeat: { status: 1, msg: 'up', time: now.toISOString() },
    });
    expect(kumaResolved.statusCode).toBe(202);
    await drainOutbox();
    const kumaAfter = await migrationPool!.query<{ status: string }>(
      `select status from incidents where id = $1`,
      [kumaIncidentId],
    );
    expect(kumaAfter.rows[0]?.status).toBe('resolved');
  });

  it('marks flapping alerts and ignores out-of-order provider timestamps', async () => {
    const { body: owner } = await register();
    const { orgId, secondary } = await createCatalog(owner);
    const integration = await createIntegration(owner, orgId, 'Flapping', 'generic', secondary.id);
    const base = {
      title: 'Flapping alert',
      description: 'Flaps',
      severity: 'SEV3',
      externalId: 'flap-1',
    };
    const states = ['firing', 'resolved', 'firing', 'resolved', 'firing'];
    for (const status of states) {
      const payload = {
        ...base,
        status,
        startedAt: now.toISOString(),
        endedAt: status === 'resolved' ? now.toISOString() : undefined,
      };
      const response = await ingest(integration.endpointId, integration.secret, payload);
      expect(response.statusCode).toBe(202);
      await drainOutbox();
      now = new Date(now.getTime() + 30_000);
    }
    const alert = await migrationPool!.query<{
      id: string;
      flapping: boolean;
      status: string;
      last_provider_at: Date;
    }>(
      `select id, flapping, status, last_provider_at from alerts
        where org_id = $1 and integration_id = $2`,
      [orgId, integration.id],
    );
    expect(alert.rows[0]?.flapping).toBe(true);
    expect(alert.rows[0]?.status).toBe('firing');

    const older = await ingest(integration.endpointId, integration.secret, {
      ...base,
      status: 'resolved',
      externalId: 'flap-1',
      startedAt: new Date(now.getTime() - 3600_000).toISOString(),
      endedAt: new Date(now.getTime() - 3600_000).toISOString(),
    });
    expect(older.statusCode).toBe(202);
    await drainOutbox();
    const afterOlder = await migrationPool!.query<{ status: string }>(
      `select status from alerts where id = $1`,
      [alert.rows[0]!.id],
    );
    expect(afterOlder.rows[0]?.status).toBe('firing');
  });

  it('enforces incident actions, versioning, idempotency, merge and permissions', async () => {
    const { body: owner } = await register();
    const { orgId, primary } = await createCatalog(owner);
    const { body: outsider } = await register();

    const declarePayload = {
      title: 'Checkout payments failing',
      serviceId: primary.id,
      severity: 'SEV1',
      description: 'Customers cannot pay',
      pageOnCall: false,
    };
    const createKey = `create-${randomUUID()}`;
    const firstCreate = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents`,
      headers: { ...auth(owner.accessToken), 'idempotency-key': createKey },
      payload: declarePayload,
    });
    expect(firstCreate.statusCode, firstCreate.body).toBe(201);
    const created = JSON.parse(firstCreate.body) as IncidentBody;
    expect(created).toMatchObject({
      number: 1,
      status: 'triggered',
      severity: 'SEV1',
      version: 1,
    });

    const retryCreate = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents`,
      headers: { ...auth(owner.accessToken), 'idempotency-key': createKey },
      payload: declarePayload,
    });
    expect(retryCreate.statusCode).toBe(201);
    expect((JSON.parse(retryCreate.body) as IncidentBody).id).toBe(created.id);

    const conflictCreate = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents`,
      headers: { ...auth(owner.accessToken), 'idempotency-key': createKey },
      payload: { ...declarePayload, title: 'Different title' },
    });
    expect(conflictCreate.statusCode).toBe(409);
    expect((JSON.parse(conflictCreate.body) as ErrorBody).code).toBe('idempotency_conflict');

    const pageOnCall = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents`,
      headers: { ...auth(owner.accessToken), 'idempotency-key': `paging-${randomUUID()}` },
      payload: { ...declarePayload, pageOnCall: true },
    });
    expect(pageOnCall.statusCode).toBe(400);
    expect((JSON.parse(pageOnCall.body) as ErrorBody).code).toBe('paging_unavailable');

    const missingKey = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents`,
      headers: auth(owner.accessToken),
      payload: declarePayload,
    });
    expect(missingKey.statusCode).toBe(400);
    expect((JSON.parse(missingKey.body) as ErrorBody).code).toBe('idempotency_key_invalid');

    // Acknowledge with version check and retry idempotency.
    const ackKey = `ack-${randomUUID()}`;
    const ack = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/acknowledge`,
      headers: actionHeaders(owner.accessToken, 1, ackKey),
    });
    expect(ack.statusCode, ack.body).toBe(200);
    const ackBody = JSON.parse(ack.body) as {
      incident: IncidentBody;
      timelineEvent: { type: string };
    };
    expect(ackBody.incident.status).toBe('investigating');
    expect(ackBody.incident.version).toBe(2);
    expect(ackBody.incident.acknowledgedAt).not.toBeNull();
    expect(ackBody.incident.acknowledgedBy?.fullName).toBe('Owner Person');
    expect(ackBody.timelineEvent.type).toBe('acknowledged');

    const ackRetry = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/acknowledge`,
      headers: actionHeaders(owner.accessToken, 1, ackKey),
    });
    expect(ackRetry.statusCode).toBe(200);
    expect((JSON.parse(ackRetry.body) as { incident: IncidentBody }).incident.version).toBe(2);

    const stale = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/severity`,
      headers: actionHeaders(owner.accessToken, 1),
      payload: { severity: 'SEV2' },
    });
    expect(stale.statusCode).toBe(409);
    const staleBody = JSON.parse(stale.body) as ErrorBody;
    expect(staleBody.code).toBe('version_conflict');
    expect(staleBody.details?.current?.version).toBe(2);

    const missingIfMatch = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/notes`,
      headers: { ...auth(owner.accessToken), 'idempotency-key': `note-${randomUUID()}` },
      payload: { body: 'note' },
    });
    expect(missingIfMatch.statusCode).toBe(400);
    expect((JSON.parse(missingIfMatch.body) as ErrorBody).code).toBe('version_required');

    // Invite a responder for assignment and idempotent second acknowledgement semantics.
    const responderEmail = `responder-${randomUUID()}@example.test`;
    await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/invitations`,
      headers: auth(owner.accessToken),
      payload: { email: responderEmail, role: 'responder' },
    });
    const inviteOutbox = await migrationPool!.query<{ payload: { text?: string } }>(
      `select payload from outbox_messages
        where payload->>'to' = $1 order by created_at desc limit 1`,
      [responderEmail],
    );
    const inviteToken = new URL(
      /https?:\/\/\S+/.exec(String(inviteOutbox.rows[0]?.payload.text))?.[0] ?? '',
    ).searchParams.get('token');
    const accepted = await app!.inject({
      method: 'POST',
      url: `/v1/auth/invitations/${inviteToken}/accept`,
      payload: { fullName: 'Responder Two', password, device: device() },
    });
    expect(accepted.statusCode).toBe(200);
    const responder = JSON.parse(accepted.body) as SessionBody;

    const assign = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/assign`,
      headers: actionHeaders(owner.accessToken, 2),
      payload: { assigneeUserId: responder.user.id },
    });
    expect(assign.statusCode, assign.body).toBe(200);
    const assigned = JSON.parse(assign.body) as { incident: IncidentBody };
    expect(assigned.incident.assignee?.fullName).toBe('Responder Two');
    expect(assigned.incident.version).toBe(3);

    const secondAck = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/acknowledge`,
      headers: actionHeaders(responder.accessToken, 3),
    });
    expect(secondAck.statusCode).toBe(200);
    const secondAckBody = JSON.parse(secondAck.body) as {
      incident: IncidentBody;
      timelineEvent: unknown;
    };
    expect(secondAckBody.incident.acknowledgedBy?.fullName).toBe('Owner Person');
    expect(secondAckBody.incident.version).toBe(3);
    expect(secondAckBody.timelineEvent).toBeNull();

    const severity = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/severity`,
      headers: actionHeaders(owner.accessToken, 3),
      payload: { severity: 'SEV2' },
    });
    expect(severity.statusCode).toBe(200);
    expect((JSON.parse(severity.body) as { incident: IncidentBody }).incident.severity).toBe(
      'SEV2',
    );

    const note = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/notes`,
      headers: actionHeaders(owner.accessToken, 4),
      payload: { body: 'Rolling back checkout deploy' },
    });
    expect(note.statusCode).toBe(200);
    expect((JSON.parse(note.body) as { timelineEvent: { note: string } }).timelineEvent.note).toBe(
      'Rolling back checkout deploy',
    );

    const resolve = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/resolve`,
      headers: actionHeaders(owner.accessToken, 5),
      payload: { note: 'Fixed' },
    });
    expect(resolve.statusCode).toBe(200);
    const resolved = JSON.parse(resolve.body) as { incident: IncidentBody };
    expect(resolved.incident.status).toBe('resolved');
    expect(resolved.incident.resolvedAt).not.toBeNull();
    const resolvedVersion = resolved.incident.version;

    const resolveAgain = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/resolve`,
      headers: actionHeaders(owner.accessToken, resolvedVersion),
    });
    expect(resolveAgain.statusCode).toBe(409);
    expect((JSON.parse(resolveAgain.body) as ErrorBody).code).toBe('invalid_transition');

    const reopen = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/reopen`,
      headers: actionHeaders(owner.accessToken, resolvedVersion),
      payload: { note: 'Still failing' },
    });
    expect(reopen.statusCode).toBe(200);
    const reopened = JSON.parse(reopen.body) as { incident: IncidentBody };
    expect(reopened.incident.status).toBe('triggered');
    expect(reopened.incident.acknowledgedAt).toBeNull();
    expect(reopened.incident.version).toBe(resolvedVersion + 1);

    const timeline = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/timeline`,
      headers: auth(owner.accessToken),
    });
    expect(timeline.statusCode, timeline.body).toBe(200);
    const timelineBody = JSON.parse(timeline.body) as {
      items: { seq: number; type: string; note: string | null }[];
    };
    expect(timelineBody.items.map((item) => item.type)).toEqual(
      expect.arrayContaining([
        'created',
        'acknowledged',
        'assigned',
        'severity_changed',
        'note',
        'resolved',
        'reopened',
      ]),
    );
    expect(timelineBody.items[0]?.seq).toBeGreaterThan(timelineBody.items[1]?.seq ?? 0);

    const responders = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/responders`,
      headers: auth(owner.accessToken),
    });
    expect(responders.statusCode).toBe(200);
    const responderUpsert = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/responders/${responder.user.id}`,
      headers: actionHeaders(owner.accessToken, reopened.incident.version),
      payload: { role: 'communicator' },
    });
    expect(responderUpsert.statusCode, responderUpsert.body).toBe(200);
    const respondersAfter = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/responders`,
      headers: auth(owner.accessToken),
    });
    expect((JSON.parse(respondersAfter.body) as { items: { role: string }[] }).items[0]?.role).toBe(
      'communicator',
    );

    // Merge duplicate incident.
    const duplicateCreate = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents`,
      headers: {
        ...auth(owner.accessToken),
        'idempotency-key': `duplicate-${randomUUID()}`,
      },
      payload: { ...declarePayload, title: 'Duplicate checkout incident', severity: 'SEV3' },
    });
    expect(duplicateCreate.statusCode).toBe(201);
    const duplicate = JSON.parse(duplicateCreate.body) as IncidentBody;
    const merge = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents/${created.id}/merge`,
      headers: actionHeaders(owner.accessToken, reopened.incident.version + 1),
      payload: { duplicateIncidentId: duplicate.id },
    });
    expect(merge.statusCode, merge.body).toBe(200);
    const mergeBody = JSON.parse(merge.body) as {
      mergedIncidentId: string;
      mergedIncidentNumber: number;
      survivingIncident: IncidentBody;
    };
    expect(mergeBody.mergedIncidentId).toBe(duplicate.id);
    expect(mergeBody.mergedIncidentNumber).toBe(2);
    expect(mergeBody.survivingIncident.version).toBe(reopened.incident.version + 2);
    const duplicateRow = await migrationPool!.query<{
      merged_into_incident_id: string | null;
      status: string;
    }>(`select merged_into_incident_id, status from incidents where id = $1`, [duplicate.id]);
    expect(duplicateRow.rows[0]).toEqual({
      merged_into_incident_id: created.id,
      status: 'resolved',
    });

    const filters = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents/filter-options`,
      headers: auth(owner.accessToken),
    });
    expect(filters.statusCode).toBe(200);
    const filterBody = JSON.parse(filters.body) as {
      clients: { name: string }[];
      services: { id: string; clientId: string }[];
    };
    expect(filterBody.clients.map((c) => c.name)).toContain('Kiryana Mart');
    expect(filterBody.services.map((s) => s.id)).toContain(primary.id);

    const filteredList = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents?status=triggered&severity=SEV2&q=Checkout&limit=1`,
      headers: auth(owner.accessToken),
    });
    expect(filteredList.statusCode).toBe(200);
    const filteredBody = JSON.parse(filteredList.body) as { items: IncidentBody[] };
    expect(filteredBody.items).toHaveLength(1);
    expect(filteredBody.items[0]?.title).toBe('Checkout payments failing');

    const crossTenant = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/incidents/${created.id}`,
      headers: auth(outsider.accessToken),
    });
    expect(crossTenant.statusCode).toBe(403);
    expect((JSON.parse(crossTenant.body) as ErrorBody).code).toBe('access_removed');
  });

  it('handles concurrent actions safely and keeps timeline append-only', async () => {
    const { body: owner } = await register();
    const { orgId, primary } = await createCatalog(owner);
    const declare = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/incidents`,
      headers: { ...auth(owner.accessToken), 'idempotency-key': `race-${randomUUID()}` },
      payload: {
        title: 'Concurrent incident',
        serviceId: primary.id,
        severity: 'SEV2',
        description: 'Concurrency check',
        pageOnCall: false,
      },
    });
    expect(declare.statusCode).toBe(201);
    const incident = JSON.parse(declare.body) as IncidentBody;

    const [first, second] = await Promise.all([
      app!.inject({
        method: 'POST',
        url: `/v1/orgs/${orgId}/incidents/${incident.id}/severity`,
        headers: actionHeaders(owner.accessToken, 1),
        payload: { severity: 'SEV1' },
      }),
      app!.inject({
        method: 'POST',
        url: `/v1/orgs/${orgId}/incidents/${incident.id}/severity`,
        headers: actionHeaders(owner.accessToken, 1),
        payload: { severity: 'SEV3' },
      }),
    ]);
    expect([first.statusCode, second.statusCode].sort()).toEqual([200, 409]);
    const conflict = first.statusCode === 409 ? first : second;
    expect((JSON.parse(conflict.body) as ErrorBody).code).toBe('version_conflict');

    const timelineRow = await migrationPool!.query<{ id: string }>(
      `select id from incident_timeline_events where org_id = $1 and incident_id = $2 limit 1`,
      [orgId, incident.id],
    );
    await expect(
      migrationPool!.query(`update incident_timeline_events set note = 'changed' where id = $1`, [
        timelineRow.rows[0]!.id,
      ]),
    ).rejects.toThrow(/append-only/);
    await expect(
      migrationPool!.query(`delete from incident_timeline_events where id = $1`, [
        timelineRow.rows[0]!.id,
      ]),
    ).rejects.toThrow(/append-only/);
  });

  it('lists and replays dead-lettered raw events and survives a Redis outage', async () => {
    const { body: owner } = await register();
    const { orgId, primary } = await createCatalog(owner);
    const integration = await createIntegration(owner, orgId, 'Dead', 'generic', primary.id);

    const deadId = randomUUID();
    const receivedAt = now;
    await migrationPool!.query(
      `insert into raw_events
         (id, org_id, integration_id, event_hash, provider, payload, normalized,
          state, attempts, is_test, received_at, dead_lettered_at, last_error)
       values ($1,$2,$3,'hash','generic','{}'::jsonb,'[]'::jsonb,'dead_lettered',8,false,$4,$4,'processing_failed')`,
      [deadId, orgId, integration.id, receivedAt],
    );

    const list = await app!.inject({
      method: 'GET',
      url: `/v1/orgs/${orgId}/ingestion/dead-letters`,
      headers: auth(owner.accessToken),
    });
    expect(list.statusCode, list.body).toBe(200);
    const listBody = JSON.parse(list.body) as {
      items: { id: string; lastError: string | null; attempts: number }[];
    };
    expect(listBody.items[0]).toMatchObject({
      id: deadId,
      lastError: 'processing_failed',
      attempts: 8,
    });

    const replay = await app!.inject({
      method: 'POST',
      url: `/v1/orgs/${orgId}/ingestion/dead-letters/${deadId}/replay`,
      headers: auth(owner.accessToken),
    });
    expect(replay.statusCode, replay.body).toBe(202);
    await drainOutbox();
    const replayed = await migrationPool!.query<{ state: string }>(
      `select state from raw_events where id = $1`,
      [deadId],
    );
    expect(replayed.rows[0]?.state).toBe('processed');

    await redis!.stop();
    const outage = await ingest(integration.endpointId, integration.secret, {
      title: 'Redis outage event',
      description: 'Must still commit',
      status: 'firing',
      severity: 'SEV4',
      externalId: `outage-${randomUUID()}`,
      startedAt: now.toISOString(),
    });
    expect(outage.statusCode, outage.body).toBe(202);
    const outageBody = JSON.parse(outage.body) as { eventId: string; accepted: boolean };
    expect(outageBody.accepted).toBe(true);
    const stored = await migrationPool!.query<{ state: string }>(
      `select state from raw_events where id = $1`,
      [outageBody.eventId],
    );
    expect(stored.rows[0]?.state).toBe('pending');
    await drainOutbox();
    const processedAfterOutage = await migrationPool!.query<{ state: string }>(
      `select state from raw_events where id = $1`,
      [outageBody.eventId],
    );
    expect(processedAfterOutage.rows[0]?.state).toBe('processed');
  }, 30_000);
});
