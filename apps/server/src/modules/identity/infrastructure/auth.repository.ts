import { Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';
import { v7 as uuidv7 } from 'uuid';

import { DatabaseService } from '../../../platform/database/database.service';
import { refreshTokenGraceSeconds } from './token.service';

export interface UserRecord {
  readonly id: string;
  readonly email: string;
  readonly fullName: string;
  readonly passwordHash: string;
  readonly mfaEnabledAt: Date | null;
  readonly mfaSecretEncrypted: string | null;
  readonly mfaSetupId: string | null;
  readonly mfaPendingSecretEncrypted: string | null;
  readonly mfaPendingExpiresAt: Date | null;
  readonly createdAt: Date;
}

export interface CreateUserRecord {
  readonly id: string;
  readonly email: string;
  readonly fullName: string;
  readonly passwordHash: string;
  readonly createdAt: Date;
}

export interface CreateSessionRecord {
  readonly sessionId: string;
  readonly userId: string;
  readonly platform: 'android' | 'ios';
  readonly deviceName: string | null;
  readonly osVersion: string | null;
  readonly appVersion: string;
  readonly refreshTokenId: string;
  readonly refreshTokenHash: string;
  readonly now: Date;
  readonly expiresAt: Date;
}

export interface RotateRefreshInput {
  readonly currentTokenHash: string;
  readonly newTokenId: string;
  readonly newTokenHash: string;
  readonly now: Date;
}

export interface RotatedRefreshResult {
  readonly userId: string;
  readonly sessionId: string;
  readonly refreshExpiresAt: Date;
}

export interface SessionRecord {
  readonly id: string;
  readonly platform: string;
  readonly deviceName: string | null;
  readonly createdAt: Date;
  readonly lastSeenAt: Date;
  readonly expiresAt: Date;
}

interface UserRow {
  id: string;
  email: string;
  full_name: string;
  password_hash: string;
  mfa_enabled_at: Date | null;
  mfa_secret_encrypted: string | null;
  mfa_setup_id: string | null;
  mfa_pending_secret_encrypted: string | null;
  mfa_pending_expires_at: Date | null;
  created_at: Date;
}

interface SessionRow {
  id: string;
  platform: string;
  device_name: string | null;
  created_at: Date;
  last_seen_at: Date;
  expires_at: Date;
}

function mapUser(row: UserRow): UserRecord {
  return {
    id: row.id,
    email: row.email,
    fullName: row.full_name,
    passwordHash: row.password_hash,
    mfaEnabledAt: row.mfa_enabled_at,
    mfaSecretEncrypted: row.mfa_secret_encrypted,
    mfaSetupId: row.mfa_setup_id,
    mfaPendingSecretEncrypted: row.mfa_pending_secret_encrypted,
    mfaPendingExpiresAt: row.mfa_pending_expires_at,
    createdAt: row.created_at,
  };
}

const userColumns = `id, email, full_name, password_hash, mfa_enabled_at, mfa_secret_encrypted,
  mfa_setup_id, mfa_pending_secret_encrypted, mfa_pending_expires_at, created_at`;

@Injectable()
export class AuthRepository {
  constructor(private readonly database: DatabaseService) {}

  async findUserByEmail(email: string): Promise<UserRecord | null> {
    const result = await this.database.pool.query<UserRow>(
      `select ${userColumns} from users where email = $1`,
      [email],
    );
    return result.rows[0] === undefined ? null : mapUser(result.rows[0]);
  }

  async findUserById(userId: string): Promise<UserRecord | null> {
    const result = await this.database.pool.query<UserRow>(
      `select ${userColumns} from users where id = $1`,
      [userId],
    );
    return result.rows[0] === undefined ? null : mapUser(result.rows[0]);
  }

  async insertUser(client: PoolClient, user: CreateUserRecord): Promise<void> {
    await client.query(
      `insert into users (id, email, full_name, password_hash, created_at, updated_at)
       values ($1, $2, $3, $4, $5, $5)`,
      [user.id, user.email, user.fullName, user.passwordHash, user.createdAt],
    );
  }

  async updatePasswordHash(
    client: PoolClient,
    userId: string,
    passwordHash: string,
    now: Date,
  ): Promise<void> {
    await client.query(
      `update users
          set password_hash = $2, updated_at = $3
        where id = $1`,
      [userId, passwordHash, now],
    );
  }

  async revokeAllSessionsForUser(
    client: PoolClient,
    userId: string,
    reason: string,
    now: Date,
  ): Promise<void> {
    await client.query(
      `update sessions
          set revoked_at = $3, revoked_reason = $2
        where user_id = $1 and revoked_at is null`,
      [userId, reason, now],
    );
  }

  async setPendingTotp(
    userId: string,
    setupId: string,
    encryptedSecret: string,
    expiresAt: Date,
    now: Date,
  ): Promise<void> {
    await this.database.pool.query(
      `update users
          set mfa_setup_id = $2,
              mfa_pending_secret_encrypted = $3,
              mfa_pending_expires_at = $4,
              updated_at = $5
        where id = $1`,
      [userId, setupId, encryptedSecret, expiresAt, now],
    );
  }

  async enableTotpAndReplaceRecoveryCodes(
    userId: string,
    setupId: string,
    encryptedSecret: string,
    enabledAt: Date,
    recoveryCodeHashes: readonly string[],
  ): Promise<boolean> {
    return this.database.withTransaction(async (client) => {
      const updated = await client.query(
        `update users
            set mfa_secret_encrypted = $3,
                mfa_enabled_at = $4,
                mfa_setup_id = null,
                mfa_pending_secret_encrypted = null,
                mfa_pending_expires_at = null,
                updated_at = $4
          where id = $1 and mfa_setup_id = $2
          returning id`,
        [userId, setupId, encryptedSecret, enabledAt],
      );
      if (updated.rowCount !== 1) {
        return false;
      }
      await this.replaceRecoveryCodesWithClient(client, userId, recoveryCodeHashes, enabledAt);
      return true;
    });
  }

  async replaceRecoveryCodes(
    userId: string,
    recoveryCodeHashes: readonly string[],
    now: Date,
  ): Promise<void> {
    await this.database.withTransaction(async (client) => {
      await this.replaceRecoveryCodesWithClient(client, userId, recoveryCodeHashes, now);
    });
  }

  private async replaceRecoveryCodesWithClient(
    client: PoolClient,
    userId: string,
    recoveryCodeHashes: readonly string[],
    now: Date,
  ): Promise<void> {
    await client.query('delete from mfa_recovery_codes where user_id = $1', [userId]);
    for (const codeHash of recoveryCodeHashes) {
      await client.query(
        `insert into mfa_recovery_codes (id, user_id, code_hash, created_at)
         values ($1, $2, $3, $4)`,
        [uuidv7(), userId, codeHash, now],
      );
    }
  }

  async consumeRecoveryCode(userId: string, codeHash: string, now: Date): Promise<boolean> {
    const result = await this.database.pool.query(
      `update mfa_recovery_codes
          set used_at = $3
        where user_id = $1 and code_hash = $2 and used_at is null
        returning id`,
      [userId, codeHash, now],
    );
    return result.rowCount === 1;
  }

  async createSession(record: CreateSessionRecord): Promise<void> {
    await this.database.withTransaction(async (client) => {
      await client.query(
        `insert into sessions
          (id, user_id, family_id, platform, device_name, os_version, app_version,
           created_at, last_seen_at, expires_at)
         values ($1, $2, $1, $3, $4, $5, $6, $7, $7, $8)`,
        [
          record.sessionId,
          record.userId,
          record.platform,
          record.deviceName,
          record.osVersion,
          record.appVersion,
          record.now,
          record.expiresAt,
        ],
      );
      await client.query(
        `insert into refresh_tokens
          (id, session_id, token_hash, created_at, expires_at)
         values ($1, $2, $3, $4, $5)`,
        [
          record.refreshTokenId,
          record.sessionId,
          record.refreshTokenHash,
          record.now,
          record.expiresAt,
        ],
      );
    });
  }

  async rotateRefreshToken(input: RotateRefreshInput): Promise<RotatedRefreshResult | null> {
    return this.database.withTransaction(async (client) => {
      const result = await client.query<{
        id: string;
        rotated_at: Date | null;
        token_revoked_at: Date | null;
        token_expires_at: Date;
        session_id: string;
        user_id: string;
        session_revoked_at: Date | null;
        session_expires_at: Date;
      }>(
        `select rt.id, rt.rotated_at, rt.revoked_at as token_revoked_at,
                rt.expires_at as token_expires_at,
                s.id as session_id, s.user_id,
                s.revoked_at as session_revoked_at,
                s.expires_at as session_expires_at
           from refresh_tokens rt
           join sessions s on s.id = rt.session_id
          where rt.token_hash = $1
          for update of rt, s`,
        [input.currentTokenHash],
      );
      const token = result.rows[0];
      if (token === undefined) {
        return null;
      }
      if (
        token.session_revoked_at !== null ||
        token.token_revoked_at !== null ||
        token.session_expires_at.getTime() <= input.now.getTime() ||
        token.token_expires_at.getTime() <= input.now.getTime()
      ) {
        return null;
      }

      if (token.rotated_at !== null) {
        const elapsedMs = input.now.getTime() - token.rotated_at.getTime();
        if (elapsedMs > refreshTokenGraceSeconds * 1000) {
          await client.query(
            `update sessions
                set revoked_at = $2, revoked_reason = 'refresh_token_reuse'
              where id = $1 and revoked_at is null`,
            [token.session_id, input.now],
          );
          return null;
        }
        await client.query(
          `update refresh_tokens
              set revoked_at = $2
            where session_id = $1 and rotated_at is null and revoked_at is null`,
          [token.session_id, input.now],
        );
      }

      await client.query(
        `insert into refresh_tokens
          (id, session_id, token_hash, created_at, expires_at)
         values ($1, $2, $3, $4, $5)`,
        [
          input.newTokenId,
          token.session_id,
          input.newTokenHash,
          input.now,
          token.session_expires_at,
        ],
      );
      if (token.rotated_at === null) {
        await client.query(
          `update refresh_tokens
              set rotated_at = $2, replaced_by_id = $3
            where id = $1`,
          [token.id, input.now, input.newTokenId],
        );
      }
      await client.query('update sessions set last_seen_at = $2 where id = $1', [
        token.session_id,
        input.now,
      ]);

      return {
        userId: token.user_id,
        sessionId: token.session_id,
        refreshExpiresAt: token.session_expires_at,
      };
    });
  }

  async revokeSessionByRefreshHash(
    refreshTokenHash: string,
    reason: string,
    now: Date,
  ): Promise<{ userId: string; sessionId: string } | null> {
    const result = await this.database.pool.query<{ user_id: string; id: string }>(
      `update sessions s
          set revoked_at = $3, revoked_reason = $2
         from refresh_tokens rt
        where rt.session_id = s.id and rt.token_hash = $1 and s.revoked_at is null
        returning s.user_id, s.id`,
      [refreshTokenHash, reason, now],
    );
    const row = result.rows[0];
    return row === undefined ? null : { userId: row.user_id, sessionId: row.id };
  }

  async findActiveSession(sessionId: string, userId: string, now: Date): Promise<boolean> {
    const result = await this.database.pool.query(
      `select 1 from sessions
        where id = $1 and user_id = $2 and revoked_at is null and expires_at > $3`,
      [sessionId, userId, now],
    );
    return result.rowCount === 1;
  }

  async listSessions(userId: string, now: Date): Promise<SessionRecord[]> {
    const result = await this.database.pool.query<SessionRow>(
      `select id, platform, device_name, created_at, last_seen_at, expires_at
         from sessions
        where user_id = $1 and revoked_at is null and expires_at > $2
        order by last_seen_at desc`,
      [userId, now],
    );
    return result.rows.map((row) => ({
      id: row.id,
      platform: row.platform,
      deviceName: row.device_name,
      createdAt: row.created_at,
      lastSeenAt: row.last_seen_at,
      expiresAt: row.expires_at,
    }));
  }

  async revokeSession(
    userId: string,
    sessionId: string,
    reason: string,
    now: Date,
  ): Promise<boolean> {
    const result = await this.database.pool.query(
      `update sessions
          set revoked_at = $3, revoked_reason = $4
        where id = $1 and user_id = $2 and revoked_at is null`,
      [sessionId, userId, now, reason],
    );
    return result.rowCount === 1;
  }

  async revokeOtherSessions(
    userId: string,
    currentSessionId: string,
    reason: string,
    now: Date,
  ): Promise<number> {
    const result = await this.database.pool.query(
      `update sessions
          set revoked_at = $3, revoked_reason = $4
        where user_id = $1 and id <> $2 and revoked_at is null`,
      [userId, currentSessionId, now, reason],
    );
    return result.rowCount ?? 0;
  }
}
