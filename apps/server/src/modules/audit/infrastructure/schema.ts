import { sql } from 'drizzle-orm';
import { index, jsonb, pgPolicy, pgTable, text, timestamp, uuid } from 'drizzle-orm/pg-core';

const currentOrgId = sql`nullif(current_setting('app.org_id', true), '')::uuid`;

export const auditLogs = pgTable(
  'audit_logs',
  {
    id: uuid('id').primaryKey(),
    orgId: uuid('org_id'),
    actorUserId: uuid('actor_user_id'),
    action: text('action').notNull(),
    targetType: text('target_type'),
    targetId: text('target_id'),
    ip: text('ip'),
    data: jsonb('data').$type<Record<string, unknown>>().notNull().default({}),
    createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [
    index('audit_logs_org_created_idx').on(table.orgId, table.createdAt),
    index('audit_logs_actor_idx').on(table.actorUserId),
    pgPolicy('audit_logs_tenant_read', {
      for: 'select',
      using: sql`${table.orgId} = ${currentOrgId}`,
    }),
  ],
).enableRLS();
