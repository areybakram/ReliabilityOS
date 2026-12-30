import { createHash } from 'node:crypto';

import { BadRequestException, ConflictException, Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';

export interface IdempotencyRequest {
  readonly orgId: string;
  readonly scope: string;
  readonly key: string;
  readonly requestHash: string;
}

const keyPattern = /^[A-Za-z0-9._:-]{8,128}$/;

@Injectable()
export class IdempotencyService {
  validateKey(key: string | undefined): string {
    if (key === undefined || !keyPattern.test(key)) {
      throw new BadRequestException({
        code: 'idempotency_key_invalid',
        message: 'Idempotency-Key header must be 8-128 safe characters',
      });
    }
    return key;
  }

  hashRequest(value: unknown): string {
    return createHash('sha256').update(JSON.stringify(value), 'utf8').digest('hex');
  }

  async execute<T>(
    client: PoolClient,
    request: IdempotencyRequest,
    operation: (client: PoolClient) => Promise<T>,
  ): Promise<T> {
    const lockName = `${request.orgId}:${request.scope}:${request.key}`;
    await client.query('select pg_advisory_xact_lock(hashtextextended($1, 0))', [lockName]);
    const existing = await client.query<{
      request_hash: string;
      response: Record<string, unknown>;
    }>(
      `select request_hash, response
         from idempotency_keys
        where org_id = $1 and scope = $2 and key = $3`,
      [request.orgId, request.scope, request.key],
    );
    const row = existing.rows[0];
    if (row !== undefined) {
      if (row.request_hash !== request.requestHash) {
        throw new ConflictException({
          code: 'idempotency_conflict',
          message: 'Idempotency-Key was already used for a different request',
        });
      }
      return row.response as T;
    }

    const result = await operation(client);
    await client.query(
      `insert into idempotency_keys (org_id, scope, key, request_hash, response, created_at)
       values ($1, $2, $3, $4, $5::jsonb, now())`,
      [request.orgId, request.scope, request.key, request.requestHash, JSON.stringify(result)],
    );
    return result;
  }
}
