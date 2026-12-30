import { sql } from 'drizzle-orm';
import {
  boolean,
  index,
  integer,
  jsonb,
  pgPolicy,
  pgTable,
  text,
  timestamp,
  uniqueIndex,
  uuid,
} from 'drizzle-orm/pg-core';

const currentOrgId = sql`nullif(current_setting('app.org_id', true), '')::uuid`;

export const alerts = pgTable(
  'alerts',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    integrationId: uuid('integration_id').notNull(),
    serviceId: uuid('service_id'),
    dedupKey: text('dedup_key').notNull(),
    provider: text('provider').notNull(),
    externalId: text('external_id'),
    status: text('status').notNull(),
    title: text('title').notNull(),
    description: text('description').notNull(),
    severity: text('severity').notNull(),
    serviceKey: text('service_key'),
    environment: text('environment'),
    labels: jsonb('labels').$type<Record<string, string>>().notNull().default({}),
    sourceUrl: text('source_url'),
    startedAt: timestamp('started_at', { withTimezone: true }),
    endedAt: timestamp('ended_at', { withTimezone: true }),
    firstSeenAt: timestamp('first_seen_at', { withTimezone: true }).notNull(),
    lastSeenAt: timestamp('last_seen_at', { withTimezone: true }).notNull(),
    resolvedAt: timestamp('resolved_at', { withTimezone: true }),
    lastProviderAt: timestamp('last_provider_at', { withTimezone: true }),
    count: integer('count').notNull().default(1),
    transitionWindowStartedAt: timestamp('transition_window_started_at', {
      withTimezone: true,
    }),
    transitionCount: integer('transition_count').notNull().default(0),
    flapping: boolean('flapping').notNull().default(false),
    isTest: boolean('is_test').notNull().default(false),
    createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
    updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    uniqueIndex('alerts_integration_dedup_unique').on(table.integrationId, table.dedupKey),
    index('alerts_org_service_idx').on(table.orgId, table.serviceId),
    index('alerts_org_status_idx').on(table.orgId, table.status),
    pgPolicy('alerts_tenant_isolation', {
      using: sql`${table.orgId} = ${currentOrgId}`,
      withCheck: sql`${table.orgId} = ${currentOrgId}`,
    }),
  ],
).enableRLS();

export const alertOccurrences = pgTable(
  'alert_occurrences',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    alertId: uuid('alert_id')
      .notNull()
      .references(() => alerts.id),
    occurredAt: timestamp('occurred_at', { withTimezone: true }).notNull(),
    count: integer('count').notNull().default(1),
  },
  (table) => [
    index('alert_occurrences_alert_time_idx').on(table.alertId, table.occurredAt),
    index('alert_occurrences_org_idx').on(table.orgId),
    pgPolicy('alert_occurrences_tenant_isolation', {
      using: sql`${table.orgId} = ${currentOrgId}`,
      withCheck: sql`${table.orgId} = ${currentOrgId}`,
    }),
  ],
).enableRLS();

export const incidentAlerts = pgTable(
  'incident_alerts',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    incidentId: uuid('incident_id').notNull(),
    alertId: uuid('alert_id')
      .notNull()
      .references(() => alerts.id),
    linkedAt: timestamp('linked_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    uniqueIndex('incident_alerts_incident_alert_unique').on(table.incidentId, table.alertId),
    index('incident_alerts_org_incident_idx').on(table.orgId, table.incidentId),
    index('incident_alerts_alert_idx').on(table.alertId),
    pgPolicy('incident_alerts_tenant_isolation', {
      using: sql`${table.orgId} = ${currentOrgId}`,
      withCheck: sql`${table.orgId} = ${currentOrgId}`,
    }),
  ],
).enableRLS();
