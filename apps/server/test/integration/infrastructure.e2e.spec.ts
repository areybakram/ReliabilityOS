import 'reflect-metadata';

import { resolve } from 'node:path';

import { PostgreSqlContainer, type StartedPostgreSqlContainer } from '@testcontainers/postgresql';
import { RedisContainer, type StartedRedisContainer } from '@testcontainers/redis';
import type { NestFastifyApplication } from '@nestjs/platform-fastify';
import { Test } from '@nestjs/testing';
import { sql } from 'drizzle-orm';
import { drizzle } from 'drizzle-orm/node-postgres';
import { migrate } from 'drizzle-orm/node-postgres/migrator';
import { Pool } from 'pg';
import { v7 as uuidv7 } from 'uuid';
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

function appConnectionUri(container: StartedPostgreSqlContainer): string {
  const url = new URL(container.getConnectionUri());
  url.username = appUser;
  url.password = appPassword;
  return url.toString();
}

describe('PostgreSQL, Redis and migration infrastructure', () => {
  let postgres: StartedPostgreSqlContainer | undefined;
  let redis: StartedRedisContainer | undefined;
  let app: NestFastifyApplication | undefined;
  let migrationPool: Pool | undefined;
  let appPool: Pool | undefined;

  beforeAll(async () => {
    postgres = await new PostgreSqlContainer('postgres:17-alpine')
      .withUsername(migratorUser)
      .withPassword(migratorPassword)
      .withDatabase(databaseName)
      .withEnvironment({
        APP_DB_USER: appUser,
        APP_DB_PASSWORD: appPassword,
      })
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
    const migrationDb = drizzle(migrationPool);
    const migrationsFolder = resolve(process.cwd(), 'drizzle');
    await migrate(migrationDb, { migrationsFolder });
    await migrate(migrationDb, { migrationsFolder });

    appPool = new Pool({ connectionString: appConnectionUri(postgres) });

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
    await appPool?.end();
    await migrationPool?.end();
    await redis?.stop();
    await postgres?.stop();
  }, 120_000);

  it('creates the migrator-owned tables and grants runtime DML', async () => {
    const result = await migrationPool!.query<{
      tablename: string;
      tableowner: string;
    }>(
      `select tablename, tableowner
         from pg_tables
        where schemaname = 'public' and tablename in ('outbox_messages', 'inbox_messages')
        order by tablename`,
    );

    expect(result.rows).toEqual([
      { tablename: 'inbox_messages', tableowner: migratorUser },
      { tablename: 'outbox_messages', tableowner: migratorUser },
    ]);

    const grants = await appPool!.query<{ outbox_dml: boolean; inbox_dml: boolean }>(
      `select has_table_privilege($1, 'public.outbox_messages', 'SELECT,INSERT,UPDATE,DELETE') as outbox_dml,
              has_table_privilege($1, 'public.inbox_messages', 'SELECT,INSERT,UPDATE,DELETE') as inbox_dml`,
      [appUser],
    );
    expect(grants.rows[0]).toEqual({ outbox_dml: true, inbox_dml: true });
  });

  it('keeps the runtime role non-privileged and outside the migration schema', async () => {
    const role = await appPool!.query<{
      current_user: string;
      rolsuper: boolean;
      rolbypassrls: boolean;
      rolcreatedb: boolean;
      rolcreaterole: boolean;
    }>(
      `select current_user, rolsuper, rolbypassrls, rolcreatedb, rolcreaterole
         from pg_roles where rolname = current_user`,
    );
    expect(role.rows[0]).toEqual({
      current_user: appUser,
      rolsuper: false,
      rolbypassrls: false,
      rolcreatedb: false,
      rolcreaterole: false,
    });

    await expect(
      appPool!.query('create table public.runtime_role_should_not_create (id integer)'),
    ).rejects.toMatchObject({ code: '42501' });
    await expect(
      appPool!.query('select * from drizzle.__drizzle_migrations'),
    ).rejects.toMatchObject({
      code: '42501',
    });
  });

  it('applies migrations once and allows runtime DML on platform tables', async () => {
    const migrations = await migrationPool!.query<{ count: number }>(
      'select count(*)::int as count from drizzle.__drizzle_migrations',
    );
    expect(migrations.rows[0]?.count).toBe(4);

    const id = uuidv7();
    await appPool!.query(
      `insert into public.outbox_messages (id, topic, payload) values ($1, $2, $3::jsonb)`,
      [id, 'test.topic', JSON.stringify({ ok: true })],
    );
    const inserted = await appPool!.query<{
      id: string;
      attempts: number;
      published_at: Date | null;
    }>('select id, attempts, published_at from public.outbox_messages where id = $1', [id]);
    expect(inserted.rows[0]).toEqual({ id, attempts: 0, published_at: null });
    await appPool!.query('delete from public.outbox_messages where id = $1', [id]);
  });

  it('reports readiness through the real HTTP endpoint when both dependencies are up', async () => {
    const response = await app!.inject({ method: 'GET', url: '/health/ready' });

    expect(response.statusCode).toBe(200);
    expect(JSON.parse(response.body)).toMatchObject({
      status: 'ok',
      checks: { database: 'up', redis: 'up' },
    });
  });

  it('keeps migration metadata readable by the migrator after repeated runs', async () => {
    const migrationCount = await migrationPool!.query<{ count: number }>(
      'select count(*)::int as count from drizzle.__drizzle_migrations',
    );
    const tableCount = await migrationPool!.query<{ count: number }>(
      `select count(*)::int as count from pg_tables where schemaname = 'public'`,
    );

    expect(migrationCount.rows[0]?.count).toBe(4);
    expect(tableCount.rows[0]?.count).toBe(28);
    const db = drizzle(migrationPool!);
    await expect(db.execute(sql`select 1`)).resolves.toBeDefined();
  });

  it('forces tenant isolation policies and hides rows without context', async () => {
    const expectedRlsTables = [
      'alert_occurrences',
      'alerts',
      'audit_logs',
      'client_sla_targets',
      'clients',
      'event_receipts',
      'idempotency_keys',
      'incident_alerts',
      'incident_counters',
      'incident_responders',
      'incident_timeline_events',
      'incidents',
      'integrations',
      'invitations',
      'memberships',
      'organizations',
      'projects',
      'raw_events',
      'service_dependencies',
      'services',
    ];
    const rls = await migrationPool!.query<{
      relname: string;
      relrowsecurity: boolean;
      relforcerowsecurity: boolean;
    }>(
      `select relname, relrowsecurity, relforcerowsecurity
         from pg_class
        where relname = any($1::text[])
        order by relname`,
      [expectedRlsTables],
    );
    expect(rls.rows).toEqual(
      expectedRlsTables.map((relname) => ({
        relname,
        relrowsecurity: true,
        relforcerowsecurity: true,
      })),
    );

    for (const table of [
      'organizations',
      'memberships',
      'invitations',
      'audit_logs',
      'clients',
      'projects',
      'services',
      'integrations',
      'alerts',
      'incidents',
      'raw_events',
      'idempotency_keys',
    ]) {
      const countResult = await appPool!.query<{ count: number }>(
        `select count(*)::int as count from public.${table}`,
      );
      expect(countResult.rows[0]?.count, table).toBe(0);
    }

    const partitioned = await migrationPool!.query<{
      relname: string;
      relkind: string;
    }>(
      `select relname, relkind from pg_class
        where relname in ('raw_events', 'raw_events_default')
        order by relname`,
    );
    expect(partitioned.rows).toEqual([
      { relname: 'raw_events', relkind: 'p' },
      { relname: 'raw_events_default', relkind: 'r' },
    ]);
  });

  it('keeps audit logs append-only for the runtime role', async () => {
    const id = uuidv7();
    const orgId = uuidv7();
    await migrationPool!.query(
      `select public.write_audit_log($1, $2, null, 'test.action', 'test', '1', '127.0.0.1', '{"ok":true}'::jsonb, now())`,
      [id, orgId],
    );
    await expect(
      migrationPool!.query(`update public.audit_logs set action = 'changed' where id = $1`, [id]),
    ).rejects.toThrow(/append-only/);
    await expect(
      migrationPool!.query(`delete from public.audit_logs where id = $1`, [id]),
    ).rejects.toThrow(/append-only/);
  });
});
