import { sql } from 'drizzle-orm';
import {
  boolean,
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

const tenantPolicy = (table: { orgId: unknown }) =>
  pgPolicy('tenant_isolation', {
    using: sql`${table.orgId} = ${currentOrgId}`,
    withCheck: sql`${table.orgId} = ${currentOrgId}`,
  });

export const clients = pgTable(
  'clients',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    name: text('name').notNull(),
    archivedAt: timestamp('archived_at', { withTimezone: true }),
    createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
    updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    uniqueIndex('clients_org_name_unique').on(table.orgId, table.name),
    index('clients_org_idx').on(table.orgId),
    tenantPolicy(table),
  ],
).enableRLS();

export const clientSlaTargets = pgTable(
  'client_sla_targets',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    clientId: uuid('client_id')
      .notNull()
      .references(() => clients.id),
    severity: text('severity').notNull(),
    ackMinutes: integer('ack_minutes').notNull(),
    resolveMinutes: integer('resolve_minutes').notNull(),
    createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
    updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    uniqueIndex('client_sla_targets_client_severity_unique').on(table.clientId, table.severity),
    index('client_sla_targets_org_idx').on(table.orgId),
    tenantPolicy(table),
  ],
).enableRLS();

export const projects = pgTable(
  'projects',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    clientId: uuid('client_id')
      .notNull()
      .references(() => clients.id),
    name: text('name').notNull(),
    archivedAt: timestamp('archived_at', { withTimezone: true }),
    createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
    updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    uniqueIndex('projects_client_name_unique').on(table.clientId, table.name),
    index('projects_org_idx').on(table.orgId),
    tenantPolicy(table),
  ],
).enableRLS();

export const services = pgTable(
  'services',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    clientId: uuid('client_id')
      .notNull()
      .references(() => clients.id),
    projectId: uuid('project_id')
      .notNull()
      .references(() => projects.id),
    name: text('name').notNull(),
    description: text('description'),
    type: text('type').notNull(),
    criticality: text('criticality').notNull(),
    ownerTeam: text('owner_team'),
    environment: text('environment').notNull(),
    repositoryUrl: text('repository_url'),
    dashboardUrl: text('dashboard_url'),
    runbookUrl: text('runbook_url'),
    escalationPolicyId: uuid('escalation_policy_id'),
    autoResolve: boolean('auto_resolve').notNull().default(false),
    archivedAt: timestamp('archived_at', { withTimezone: true }),
    createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
    updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    uniqueIndex('services_org_name_unique').on(table.orgId, table.name),
    index('services_org_client_idx').on(table.orgId, table.clientId),
    tenantPolicy(table),
  ],
).enableRLS();

export const serviceDependencies = pgTable(
  'service_dependencies',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    serviceId: uuid('service_id')
      .notNull()
      .references(() => services.id),
    dependsOnServiceId: uuid('depends_on_service_id')
      .notNull()
      .references(() => services.id),
    createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    uniqueIndex('service_dependencies_edge_unique').on(table.serviceId, table.dependsOnServiceId),
    index('service_dependencies_org_idx').on(table.orgId),
    tenantPolicy(table),
  ],
).enableRLS();
