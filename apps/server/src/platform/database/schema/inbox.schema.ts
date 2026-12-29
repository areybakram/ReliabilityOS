import { primaryKey, pgTable, text, timestamp, uuid } from 'drizzle-orm/pg-core';

export const inboxMessages = pgTable(
  'inbox_messages',
  {
    consumer: text('consumer').notNull(),
    messageId: uuid('message_id').notNull(),
    processedAt: timestamp('processed_at', { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [primaryKey({ columns: [table.consumer, table.messageId] })],
);
