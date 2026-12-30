import { Inject, Injectable } from '@nestjs/common';

import { RedisService } from '../cache/redis.service';
import { APP_CLOCK, type Clock } from '../clock/clock';
import { APP_CONFIG, type AppConfig } from '../config/config';
import { DatabaseService } from '../database/database.service';
import { AppLoggerService } from '../logging/app-logger.service';
import { EMAIL_SENDER, EmailSendError, type EmailSender } from '../email/email';
import {
  EMAIL_SEND_TOPIC,
  OutboxHandlerError,
  type OutboxEmailPayload,
  type OutboxHandlerRegistration,
} from './outbox';

export interface OutboxProcessResult {
  readonly outcome: 'empty' | 'published' | 'retry_scheduled' | 'dead_lettered';
  readonly messageId: string | null;
}

interface ClaimedOutboxRow {
  id: string;
  topic: string;
  payload: Record<string, unknown>;
  attempts: number;
}

function parseEmailPayload(payload: Record<string, unknown>): OutboxEmailPayload | null {
  const to = payload.to;
  const subject = payload.subject;
  const html = payload.html;
  const text = payload.text;
  if (typeof to !== 'string' || typeof subject !== 'string' || typeof html !== 'string') {
    return null;
  }
  if (text !== undefined && typeof text !== 'string') {
    return null;
  }
  return { to, subject, html, ...(text === undefined ? {} : { text }) };
}

@Injectable()
export class OutboxRelayService {
  private readonly handlers = new Map<string, OutboxHandlerRegistration>();

  constructor(
    @Inject(APP_CONFIG) private readonly config: AppConfig,
    @Inject(APP_CLOCK) private readonly clock: Clock,
    private readonly database: DatabaseService,
    private readonly redis: RedisService,
    @Inject(EMAIL_SENDER) private readonly emailSender: EmailSender,
    private readonly logger: AppLoggerService,
  ) {}

  registerHandler(topic: string, registration: OutboxHandlerRegistration): void {
    this.handlers.set(topic, registration);
  }

  async processAvailable(limit = 50): Promise<number> {
    let processed = 0;
    for (let index = 0; index < limit; index++) {
      const result = await this.processNext();
      if (result.outcome === 'empty') {
        break;
      }
      processed++;
    }
    return processed;
  }

  async processNext(now: Date = this.clock.now()): Promise<OutboxProcessResult> {
    const claimed = await this.claimNext(now);
    if (claimed === null) {
      return { outcome: 'empty', messageId: null };
    }

    try {
      await this.dispatch(claimed);
      await this.database.pool.query(
        `update outbox_messages
            set published_at = $2,
                payload = '{}'::jsonb,
                last_error = null
          where id = $1 and published_at is null`,
        [claimed.id, now],
      );
      await this.notifyRedis();
      this.logger.info('Outbox message published', {
        outboxId: claimed.id,
        topic: claimed.topic,
        attempts: claimed.attempts,
      });
      return { outcome: 'published', messageId: claimed.id };
    } catch (error) {
      const retryable =
        error instanceof EmailSendError || error instanceof OutboxHandlerError
          ? error.retryable
          : true;
      const errorCode =
        error instanceof EmailSendError
          ? error.providerCode
          : error instanceof OutboxHandlerError
            ? error.code
            : 'unexpected_dispatch_error';
      if (!retryable || claimed.attempts >= this.config.outbox.maxAttempts) {
        await this.deadLetter(claimed.id, now, errorCode);
        const registration = this.handlers.get(claimed.topic);
        if (registration?.onDeadLetter !== undefined) {
          try {
            await registration.onDeadLetter(claimed.payload, errorCode);
          } catch {
            this.logger.warn('Outbox dead-letter callback failed', {
              outboxId: claimed.id,
              topic: claimed.topic,
            });
          }
        }
        this.logger.error('Outbox message dead-lettered', {
          outboxId: claimed.id,
          topic: claimed.topic,
          attempts: claimed.attempts,
          code: errorCode,
        });
        return { outcome: 'dead_lettered', messageId: claimed.id };
      }

      const delaySeconds =
        this.config.outbox.retryBaseDelaySeconds * 2 ** Math.max(0, claimed.attempts - 1);
      const availableAt = new Date(now.getTime() + Math.min(delaySeconds, 3600) * 1000);
      await this.database.pool.query(
        `update outbox_messages
            set available_at = $2,
                last_error = $3
          where id = $1 and published_at is null and dead_lettered_at is null`,
        [claimed.id, availableAt, errorCode],
      );
      this.logger.warn('Outbox message scheduled for retry', {
        outboxId: claimed.id,
        topic: claimed.topic,
        attempts: claimed.attempts,
        code: errorCode,
      });
      return { outcome: 'retry_scheduled', messageId: claimed.id };
    }
  }

  private async claimNext(now: Date): Promise<ClaimedOutboxRow | null> {
    const leaseUntil = new Date(now.getTime() + this.config.outbox.leaseSeconds * 1000);
    return this.database.withTransaction(async (client) => {
      const selected = await client.query<{
        id: string;
        topic: string;
        payload: Record<string, unknown>;
      }>(
        `select id, topic, payload
           from outbox_messages
          where published_at is null
            and dead_lettered_at is null
            and available_at <= $1
          order by available_at asc, created_at asc
          limit 1
          for update skip locked`,
        [now],
      );
      const row = selected.rows[0];
      if (row === undefined) {
        return null;
      }
      const updated = await client.query<{ attempts: number }>(
        `update outbox_messages
            set attempts = attempts + 1,
                available_at = $2
          where id = $1
          returning attempts`,
        [row.id, leaseUntil],
      );
      return {
        id: row.id,
        topic: row.topic,
        payload: row.payload,
        attempts: updated.rows[0]?.attempts ?? 1,
      };
    });
  }

  private async dispatch(row: ClaimedOutboxRow): Promise<void> {
    if (row.topic !== EMAIL_SEND_TOPIC) {
      const registration = this.handlers.get(row.topic);
      if (registration === undefined) {
        throw new OutboxHandlerError(
          `Unsupported outbox topic: ${row.topic}`,
          'unsupported_topic',
          false,
        );
      }
      await registration.handle(row.payload);
      return;
    }
    const payload = parseEmailPayload(row.payload);
    if (payload === null) {
      throw new EmailSendError('Malformed email outbox payload', {
        providerCode: 'malformed_email_payload',
        retryable: false,
      });
    }
    await this.emailSender.send({
      to: payload.to,
      subject: payload.subject,
      html: payload.html,
      ...(payload.text === undefined ? {} : { text: payload.text }),
      idempotencyKey: `outbox-${row.id}`,
    });
  }

  private async deadLetter(messageId: string, now: Date, errorCode: string): Promise<void> {
    await this.database.pool.query(
      `update outbox_messages
          set dead_lettered_at = $2,
              last_error = $3
        where id = $1 and published_at is null and dead_lettered_at is null`,
      [messageId, now, errorCode],
    );
  }

  private async notifyRedis(): Promise<void> {
    try {
      await this.redis.ensureConnected();
      await this.redis.client.publish('outbox.published', '1');
    } catch {
      this.logger.debug('Outbox notification skipped because Redis is unavailable');
    }
  }
}
