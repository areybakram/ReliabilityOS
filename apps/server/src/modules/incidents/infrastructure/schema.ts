import { sql } from 'drizzle-orm';
import {
  index,
  integer,
  pgPolicy,
  pgTable,
  text,
  timestamp,
  uniqueIndex,
  uuid,
} from 'drizzle-orm/pg-core';

const currentOrgId = sql`nullif(current_setting('app.org_id', true), '')::uuid`;

export const incidents = pgTable(
  'incidents',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    number: integer('number').notNull(),
    title: text('title').notNull(),
    description: text('description').notNull(),
    status: text('status').notNull(),
    severity: text('severity').notNull(),
    version: integer('version').notNull().default(1),
    serviceId: uuid('service_id').notNull(),
    clientId: uuid('client_id').notNull(),
    environment: text('environment').notNull(),
    integrationId: uuid('integration_id'),
    dedupKey: text('dedup_key'),
    createdByType: text('created_by_type').notNull(),
    createdByUserId: uuid('created_by_user_id'),
    commanderUserId: uuid('commander_user_id'),
    assigneeUserId: uuid('assignee_user_id'),
    acknowledgedAt: timestamp('acknowledged_at', { withTimezone: true }),
    acknowledgedByUserId: uuid('acknowledged_by_user_id'),
    mitigatedAt: timestamp('mitigated_at', { withTimezone: true }),
    resolvedAt: timestamp('resolved_at', { withTimezone: true }),
    reopenedAt: timestamp('reopened_at', { withTimezone: true }),
    mergedIntoIncidentId: uuid('merged_into_incident_id'),
    createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
    updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    uniqueIndex('incidents_org_number_unique').on(table.orgId, table.number),
    uniqueIndex('incidents_open_dedup_unique')
      .on(table.orgId, table.integrationId, table.dedupKey)
      .where(
        sql`${table.status} <> 'resolved' and ${table.dedupKey} is not null and ${table.mergedIntoIncidentId} is null`,
      ),
    index('incidents_org_status_created_idx').on(table.orgId, table.status, table.createdAt),
    index('incidents_org_service_idx').on(table.orgId, table.serviceId),
    index('incidents_org_client_idx').on(table.orgId, table.clientId),
    pgPolicy('incidents_tenant_isolation', {
      using: sql`${table.orgId} = ${currentOrgId}`,
      withCheck: sql`${table.orgId} = ${currentOrgId}`,
    }),
  ],
).enableRLS();

export const incidentCounters = pgTable(
  'incident_counters',
  {
    orgId: uuid('org_id').primaryKey(),
    lastNumber: integer('last_number').notNull().default(0),
  },
  (table) => [
    pgPolicy('incident_counters_tenant_isolation', {
      using: sql`${table.orgId} = ${currentOrgId}`,
      withCheck: sql`${table.orgId} = ${currentOrgId}`,
    }),
  ],
).enableRLS();

export const incidentTimelineEvents = pgTable(
  'incident_timeline_events',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    incidentId: uuid('incident_id').notNull(),
    seq: integer('seq').notNull(),
    type: text('type').notNull(),
    actorType: text('actor_type').notNull(),
    actorUserId: uuid('actor_user_id'),
    note: text('note'),
    fromStatus: text('from_status'),
    toStatus: text('to_status'),
    fromSeverity: text('from_severity'),
    toSeverity: text('to_severity'),
    targetUserId: uuid('target_user_id'),
    referenceEventId: uuid('reference_event_id'),
    mergedIncidentId: uuid('merged_incident_id'),
    createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    uniqueIndex('incident_timeline_incident_seq_unique').on(table.incidentId, table.seq),
    index('incident_timeline_org_incident_idx').on(table.orgId, table.incidentId),
    pgPolicy('incident_timeline_tenant_isolation', {
      using: sql`${table.orgId} = ${currentOrgId}`,
      withCheck: sql`${table.orgId} = ${currentOrgId}`,
    }),
  ],
).enableRLS();

export const incidentResponders = pgTable(
  'incident_responders',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    incidentId: uuid('incident_id').notNull(),
    userId: uuid('user_id').notNull(),
    role: text('role').notNull(),
    joinedAt: timestamp('joined_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    uniqueIndex('incident_responders_incident_user_unique').on(table.incidentId, table.userId),
    index('incident_responders_org_idx').on(table.orgId),
    pgPolicy('incident_responders_tenant_isolation', {
      using: sql`${table.orgId} = ${currentOrgId}`,
      withCheck: sql`${table.orgId} = ${currentOrgId}`,
    }),
  ],
).enableRLS();
