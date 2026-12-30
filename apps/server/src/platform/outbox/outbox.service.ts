import { Inject, Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';
import { v7 as uuidv7 } from 'uuid';

import { APP_CLOCK, type Clock } from '../clock/clock';
import type { EnqueueOutboxMessage } from './outbox';

@Injectable()
export class OutboxService {
  constructor(@Inject(APP_CLOCK) private readonly clock: Clock) {}

  async enqueue(client: PoolClient, message: EnqueueOutboxMessage): Promise<string> {
    const now = this.clock.now();
    const id = uuidv7();
    await client.query(
      `insert into outbox_messages
         (id, topic, payload, org_id, created_at, available_at)
       values ($1, $2, $3::jsonb, $4, $5, $6)`,
      [
        id,
        message.topic,
        JSON.stringify(message.payload),
        message.orgId ?? null,
        now,
        message.availableAt ?? now,
      ],
    );
    return id;
  }
}
