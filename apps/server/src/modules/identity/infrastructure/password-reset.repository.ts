import { Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';

export interface InsertPasswordResetRecord {
  readonly id: string;
  readonly userId: string;
  readonly tokenHash: string;
  readonly createdAt: Date;
  readonly expiresAt: Date;
}

@Injectable()
export class PasswordResetRepository {
  async revokeActiveTokensForUser(client: PoolClient, userId: string, now: Date): Promise<void> {
    await client.query(
      `update password_reset_tokens
          set revoked_at = $2
        where user_id = $1 and used_at is null and revoked_at is null`,
      [userId, now],
    );
  }

  async insertToken(client: PoolClient, record: InsertPasswordResetRecord): Promise<void> {
    await client.query(
      `insert into password_reset_tokens
         (id, user_id, token_hash, created_at, expires_at)
       values ($1, $2, $3, $4, $5)`,
      [record.id, record.userId, record.tokenHash, record.createdAt, record.expiresAt],
    );
  }

  async consumeToken(client: PoolClient, tokenHash: string, now: Date): Promise<string | null> {
    const result = await client.query<{ user_id: string }>(
      `update password_reset_tokens
          set used_at = $2
        where token_hash = $1
          and used_at is null
          and revoked_at is null
          and expires_at > $2
        returning user_id`,
      [tokenHash, now],
    );
    return result.rows[0]?.user_id ?? null;
  }
}
