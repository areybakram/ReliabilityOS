import { createHash } from 'node:crypto';

import { Inject, Injectable, NotFoundException } from '@nestjs/common';
import type { PoolClient } from 'pg';
import { v7 as uuidv7 } from 'uuid';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { DatabaseService } from '../../../platform/database/database.service';
import type { NormalizedAlert } from '../../../platform/domain/normalized-alert';
import { OutboxService } from '../../../platform/outbox/outbox.service';
import { RAW_EVENT_PROCESS_TOPIC } from './ingestion.constants';

export interface RawEventRow {
  readonly id: string;
  readonly orgId: string;
  readonly integrationId: string;
  readonly eventHash: string;
  readonly provider: string;
  readonly normalized: NormalizedAlert[];
  readonly state: string;
  readonly attempts: number;
  readonly isTest: boolean;
  readonly receivedAt: Date;
  readonly processedAt: Date | null;
  readonly lastError: string | null;
}

interface RawEventDbRow {
  id: string;
  org_id: string;
  integration_id: string;
  event_hash: string;
  provider: string;
  normalized: NormalizedAlert[];
  state: string;
  attempts: number;
  is_test: boolean;
  received_at: Date;
  processed_at: Date | null;
  last_error: string | null;
}

export function computeEventHash(alerts: readonly NormalizedAlert[]): string {
  const canonical = alerts.map((alert) => ({
    dedupKey: alert.dedupKey,
    status: alert.status,
    startedAt: alert.startedAt?.toISOString() ?? null,
    endedAt: alert.endedAt?.toISOString() ?? null,
  }));
  return createHash('sha256').update(JSON.stringify(canonical), 'utf8').digest('hex');
}

export interface InsertRawEventRecord {
  readonly id: string;
  readonly orgId: string;
  readonly integrationId: string;
  readonly eventHash: string;
  readonly provider: string;
  readonly payload: unknown;
  readonly normalized: readonly NormalizedAlert[];
  readonly isTest: boolean;
  readonly receivedAt: Date;
}

@Injectable()
export class IngestionRepository {
  constructor(
    @Inject(APP_CLOCK) private readonly clock: Clock,
    private readonly database: DatabaseService,
    private readonly outbox: OutboxService,
  ) {}

  async acceptEvent(
    client: PoolClient,
    record: InsertRawEventRecord,
  ): Promise<{ duplicate: boolean; rawEventId: string }> {
    const existing = await client.query<{ id: string; raw_event_id: string | null }>(
      `select id, raw_event_id from event_receipts
        where org_id = $1 and integration_id = $2 and event_hash = $3
        for update`,
      [record.orgId, record.integrationId, record.eventHash],
    );
    if (existing.rows[0] !== undefined) {
      await client.query(
        `update event_receipts
            set count = count + 1, last_seen_at = $2
          where id = $1`,
        [existing.rows[0].id, record.receivedAt],
      );
      return {
        duplicate: true,
        rawEventId: existing.rows[0].raw_event_id ?? record.id,
      };
    }

    await client.query(
      `insert into event_receipts
         (id, org_id, integration_id, event_hash, raw_event_id, first_seen_at, last_seen_at, count)
       values ($1, $2, $3, $4, $5, $6, $6, 1)`,
      [
        uuidv7(),
        record.orgId,
        record.integrationId,
        record.eventHash,
        record.id,
        record.receivedAt,
      ],
    );
    await client.query(
      `insert into raw_events
         (id, org_id, integration_id, event_hash, provider, payload, normalized,
          state, attempts, is_test, received_at)
       values ($1, $2, $3, $4, $5, $6::jsonb, $7::jsonb, 'pending', 0, $8, $9)`,
      [
        record.id,
        record.orgId,
        record.integrationId,
        record.eventHash,
        record.provider,
        JSON.stringify(record.payload),
        JSON.stringify(record.normalized),
        record.isTest,
        record.receivedAt,
      ],
    );
    await this.outbox.enqueue(client, {
      topic: RAW_EVENT_PROCESS_TOPIC,
      orgId: record.orgId,
      payload: {
        rawEventId: record.id,
        orgId: record.orgId,
        receivedAt: record.receivedAt.toISOString(),
      },
    });
    return { duplicate: false, rawEventId: record.id };
  }

  async findForProcess(
    orgId: string,
    rawEventId: string,
    receivedAt: Date,
  ): Promise<RawEventRow | null> {
    return this.database.withOrgContext(orgId, null, async (client) => {
      const result = await client.query<RawEventDbRow>(
        `select id, org_id, integration_id, event_hash, provider, normalized,
                state, attempts, is_test, received_at, processed_at, last_error
           from raw_events
          where id = $1 and org_id = $2 and received_at = $3`,
        [rawEventId, orgId, receivedAt],
      );
      const row = result.rows[0];
      return row === undefined ? null : mapRawEvent(row);
    });
  }

  async markProcessed(orgId: string, rawEventId: string, receivedAt: Date): Promise<void> {
    const now = this.clock.now();
    await this.database.withOrgContext(orgId, null, async (client) => {
      await client.query(
        `update raw_events
            set state = 'processed', processed_at = $4, last_error = null
          where id = $1 and org_id = $2 and received_at = $3`,
        [rawEventId, orgId, receivedAt, now],
      );
    });
  }

  async markDeadLetter(
    orgId: string,
    rawEventId: string,
    receivedAt: Date,
    errorCode: string,
  ): Promise<void> {
    const now = this.clock.now();
    await this.database.withOrgContext(orgId, null, async (client) => {
      await client.query(
        `update raw_events
            set state = 'dead_lettered', attempts = attempts + 1,
                dead_lettered_at = $4, last_error = $5
          where id = $1 and org_id = $2 and received_at = $3`,
        [rawEventId, orgId, receivedAt, now, errorCode],
      );
    });
  }

  async listDeadLetters(
    orgId: string,
    cursor: { receivedAt: Date; id: string } | null,
    limit: number,
  ): Promise<{
    items: {
      id: string;
      integrationId: string;
      provider: string;
      receivedAt: Date;
      attempts: number;
      lastError: string | null;
      deadLetteredAt: string | null;
    }[];
    nextCursor: { receivedAt: Date; id: string } | null;
  }> {
    const rows = await this.database.withOrgContext(orgId, null, async (client) => {
      const params: unknown[] = [orgId];
      let cursorSql = '';
      if (cursor !== null) {
        params.push(cursor.receivedAt, cursor.id);
        cursorSql = `and (received_at, id) < ($2, $3::uuid)`;
      }
      params.push(limit + 1);
      return client.query<{
        id: string;
        integration_id: string;
        provider: string;
        received_at: Date;
        attempts: number;
        last_error: string | null;
        dead_lettered_at: string | null;
      }>(
        `select id, integration_id, provider, received_at, attempts, last_error,
                dead_lettered_at::text as dead_lettered_at
           from raw_events
          where org_id = $1 and state = 'dead_lettered' ${cursorSql}
          order by received_at desc, id desc
          limit $${params.length}`,
        params,
      );
    });
    const hasMore = rows.rows.length > limit;
    const page = rows.rows.slice(0, limit);
    const last = page[page.length - 1];
    return {
      items: page.map((row) => ({
        id: row.id,
        integrationId: row.integration_id,
        provider: row.provider,
        receivedAt: row.received_at,
        attempts: row.attempts,
        lastError: row.last_error,
        deadLetteredAt: row.dead_lettered_at,
      })),
      nextCursor:
        hasMore && last !== undefined ? { receivedAt: last.received_at, id: last.id } : null,
    };
  }

  async replayDeadLetter(orgId: string, rawEventId: string): Promise<Date> {
    return this.database.withOrgContext(orgId, null, async (client) => {
      const found = await client.query<{ id: string; received_at: Date; org_id: string }>(
        `select id, received_at, org_id from raw_events
          where id = $1 and org_id = $2 and state = 'dead_lettered'
          for update`,
        [rawEventId, orgId],
      );
      const row = found.rows[0];
      if (row === undefined) {
        throw new NotFoundException({
          code: 'dead_letter_not_found',
          message: 'Dead-lettered event not found',
        });
      }
      await client.query(
        `update raw_events
            set state = 'pending', attempts = 0, dead_lettered_at = null,
                last_error = null, processed_at = null
          where id = $1 and org_id = $2 and received_at = $3`,
        [rawEventId, orgId, row.received_at],
      );
      await this.outbox.enqueue(client, {
        topic: RAW_EVENT_PROCESS_TOPIC,
        orgId,
        payload: {
          rawEventId,
          orgId,
          receivedAt: row.received_at.toISOString(),
        },
      });
      return row.received_at;
    });
  }

  async recordAttemptFailure(
    orgId: string,
    rawEventId: string,
    receivedAt: Date,
    errorCode: string,
  ): Promise<void> {
    await this.database.withOrgContext(orgId, null, async (client) => {
      await client.query(
        `update raw_events
            set attempts = attempts + 1, last_error = $4
          where id = $1 and org_id = $2 and received_at = $3 and state = 'pending'`,
        [rawEventId, orgId, receivedAt, errorCode],
      );
    });
  }
}

function mapRawEvent(row: RawEventDbRow): RawEventRow {
  const normalized = Array.isArray(row.normalized)
    ? row.normalized.map((item) => {
        const alert = item as unknown as Record<string, unknown>;
        return {
          ...(alert as unknown as NormalizedAlert),
          startedAt: parseJsonDate(alert.startedAt),
          endedAt: parseJsonDate(alert.endedAt),
        };
      })
    : [];
  return {
    id: row.id,
    orgId: row.org_id,
    integrationId: row.integration_id,
    eventHash: row.event_hash,
    provider: row.provider,
    normalized,
    state: row.state,
    attempts: row.attempts,
    isTest: row.is_test,
    receivedAt: row.received_at,
    processedAt: row.processed_at,
    lastError: row.last_error,
  };
}

function parseJsonDate(value: unknown): Date | null {
  if (typeof value !== 'string') {
    return null;
  }
  const parsed = new Date(value);
  return Number.isNaN(parsed.getTime()) ? null : parsed;
}
