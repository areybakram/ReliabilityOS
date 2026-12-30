import { Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';

import { DatabaseService } from '../../../platform/database/database.service';
import type { OrgRole } from '../../tenancy/domain/membership';

export interface InsertInvitationRecord {
  readonly id: string;
  readonly orgId: string;
  readonly email: string;
  readonly role: OrgRole;
  readonly tokenHash: string;
  readonly invitedByUserId: string;
  readonly expiresAt: Date;
  readonly createdAt: Date;
}

export interface InvitationPreviewRecord {
  readonly invitationId: string;
  readonly organizationId: string;
  readonly organizationName: string;
  readonly inviterName: string;
  readonly email: string;
  readonly role: string;
  readonly expiresAt: Date;
  readonly acceptedAt: Date | null;
  readonly revokedAt: Date | null;
}

export interface InvitationForAcceptRecord {
  readonly invitationId: string;
  readonly organizationId: string;
  readonly email: string;
  readonly role: string;
  readonly expiresAt: Date;
  readonly acceptedAt: Date | null;
  readonly revokedAt: Date | null;
}

interface PreviewRow {
  invitation_id: string;
  organization_id: string;
  organization_name: string;
  inviter_name: string;
  email: string;
  role: string;
  expires_at: Date;
  accepted_at: Date | null;
  revoked_at: Date | null;
}

interface AcceptRow {
  invitation_id: string;
  organization_id: string;
  email: string;
  role: string;
  expires_at: Date;
  accepted_at: Date | null;
  revoked_at: Date | null;
}

@Injectable()
export class InvitationRepository {
  constructor(private readonly database: DatabaseService) {}

  async findPendingByEmail(
    client: PoolClient,
    orgId: string,
    email: string,
  ): Promise<string | null> {
    const result = await client.query<{ id: string }>(
      `select id from invitations
        where org_id = $1 and lower(email) = $2
          and accepted_at is null and revoked_at is null
        limit 1`,
      [orgId, email],
    );
    return result.rows[0]?.id ?? null;
  }

  async insertInvitation(client: PoolClient, record: InsertInvitationRecord): Promise<void> {
    await client.query(
      `insert into invitations
         (id, org_id, email, role, token_hash, invited_by_user_id, expires_at, created_at)
       values ($1, $2, $3, $4, $5, $6, $7, $8)`,
      [
        record.id,
        record.orgId,
        record.email,
        record.role,
        record.tokenHash,
        record.invitedByUserId,
        record.expiresAt,
        record.createdAt,
      ],
    );
  }

  async revokeInvitation(
    client: PoolClient,
    orgId: string,
    invitationId: string,
    now: Date,
  ): Promise<boolean> {
    const result = await client.query(
      `update invitations
          set revoked_at = $3
        where id = $1 and org_id = $2 and accepted_at is null and revoked_at is null
        returning id`,
      [invitationId, orgId, now],
    );
    return result.rowCount === 1;
  }

  async previewByTokenHash(tokenHash: string): Promise<InvitationPreviewRecord | null> {
    const result = await this.database.pool.query<PreviewRow>(
      `select invitation_id, organization_id, organization_name, inviter_name,
              email, role, expires_at, accepted_at, revoked_at
         from public.auth_invitation_preview($1)`,
      [tokenHash],
    );
    const row = result.rows[0];
    if (row === undefined) {
      return null;
    }
    return {
      invitationId: row.invitation_id,
      organizationId: row.organization_id,
      organizationName: row.organization_name,
      inviterName: row.inviter_name,
      email: row.email,
      role: row.role,
      expiresAt: row.expires_at,
      acceptedAt: row.accepted_at,
      revokedAt: row.revoked_at,
    };
  }

  async lockForAccept(
    client: PoolClient,
    tokenHash: string,
  ): Promise<InvitationForAcceptRecord | null> {
    const result = await client.query<AcceptRow>(
      `select invitation_id, organization_id, email, role, expires_at, accepted_at, revoked_at
         from public.auth_invitation_for_accept($1)`,
      [tokenHash],
    );
    const row = result.rows[0];
    if (row === undefined) {
      return null;
    }
    return {
      invitationId: row.invitation_id,
      organizationId: row.organization_id,
      email: row.email,
      role: row.role,
      expiresAt: row.expires_at,
      acceptedAt: row.accepted_at,
      revokedAt: row.revoked_at,
    };
  }

  async markAccepted(
    client: PoolClient,
    invitationId: string,
    userId: string,
    now: Date,
  ): Promise<boolean> {
    const result = await client.query(
      `update invitations
          set accepted_at = $2, accepted_by_user_id = $3
        where id = $1 and accepted_at is null and revoked_at is null
        returning id`,
      [invitationId, now, userId],
    );
    return result.rowCount === 1;
  }
}
