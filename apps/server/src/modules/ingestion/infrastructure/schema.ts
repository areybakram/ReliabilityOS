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

export const eventReceipts = pgTable(
  'event_receipts',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id').notNull(),
    integrationId: uuid('integration_id').notNull(),
    eventHash: text('event_hash').notNull(),
    rawEventId: uuid('raw_event_id'),
    firstSeenAt: timestamp('first_seen_at', { withTimezone: true }).notNull(),
    lastSeenAt: timestamp('last_seen_at', { withTimezone: true }).notNull(),
    count: integer('count').notNull().default(1),
  },
  (table) => [
    uniqueIndex('event_receipts_integration_hash_unique').on(table.integrationId, table.eventHash),
    index('event_receipts_org_idx').on(table.orgId),
    pgPolicy('event_receipts_tenant_isolation', {
      using: sql`${table.orgId} = ${currentOrgId}`,
      withCheck: sql`${table.orgId} = ${currentOrgId}`,
    }),
  ],
).enableRLS();
