import { sql } from 'drizzle-orm';
import {
  boolean,
  index,
  pgPolicy,
  pgTable,
  text,
  timestamp,
  uniqueIndex,
  uuid,
} from 'drizzle-orm/pg-core';

const currentOrgId = sql`nullif(current_setting('app.org_id', true), '')::uuid`;

export const integrations = pgTable(
  'integrations',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    name: text('name').notNull(),
    type: text('type').notNull(),
    endpointId: uuid('endpoint_id').notNull(),
    secretHash: text('secret_hash').notNull(),
    defaultServiceId: uuid('default_service_id'),
    defaultSeverity: text('default_severity').notNull().default('SEV3'),
    enabled: boolean('enabled').notNull().default(true),
    createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
    updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
    secretRotatedAt: timestamp('secret_rotated_at', { withTimezone: true }),
    lastEventAt: timestamp('last_event_at', { withTimezone: true }),
  },
  (table) => [
    uniqueIndex('integrations_org_name_unique').on(table.orgId, table.name),
    uniqueIndex('integrations_endpoint_id_unique').on(table.endpointId),
    index('integrations_org_idx').on(table.orgId),
    pgPolicy('integrations_tenant_isolation', {
      using: sql`${table.orgId} = ${currentOrgId}`,
      withCheck: sql`${table.orgId} = ${currentOrgId}`,
    }),
  ],
).enableRLS();
