import { ForbiddenException, Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';
import { v7 as uuidv7 } from 'uuid';

import { DatabaseService } from '../../../platform/database/database.service';
import {
  type OrganizationMembership,
  type OrgPermission,
  type OrgRole,
  type OrgStatus,
  permissionsForRole,
} from '../domain/membership';

interface MembershipRow {
  org_id: string;
  name: string;
  role: OrgRole;
  status: OrgStatus;
}

@Injectable()
export class TenancyService {
  constructor(private readonly database: DatabaseService) {}

  async createOwnerOrganization(
    client: PoolClient,
    ownerUserId: string,
    organizationName: string,
  ): Promise<string> {
    const organizationId = uuidv7();
    await client.query("select set_config('app.org_id', $1, true)", [organizationId]);
    await client.query('insert into organizations (id, name) values ($1, $2)', [
      organizationId,
      organizationName,
    ]);
    await client.query(
      `insert into memberships (id, org_id, user_id, role, status)
       values ($1, $2, $3, 'owner', 'active')`,
      [uuidv7(), organizationId, ownerUserId],
    );
    return organizationId;
  }

  async getMembershipForUser(
    orgId: string,
    userId: string,
  ): Promise<OrganizationMembership | null> {
    return this.database.withOrgContext(orgId, userId, async (client) => {
      const result = await client.query<MembershipRow>(
        `select m.org_id, o.name, m.role, m.status
           from memberships m
           join organizations o on o.id = m.org_id
          where m.org_id = $1 and m.user_id = $2`,
        [orgId, userId],
      );
      const row = result.rows[0];
      if (row === undefined) {
        return null;
      }
      return {
        organizationId: row.org_id,
        name: row.name,
        role: row.role,
        status: row.status,
        permissions: permissionsForRole(row.role),
      };
    });
  }

  async requirePermission(
    orgId: string,
    userId: string,
    permission: OrgPermission,
  ): Promise<OrganizationMembership> {
    const membership = await this.getMembershipForUser(orgId, userId);
    if (membership === null || membership.status !== 'active') {
      throw new ForbiddenException({
        code: 'access_removed',
        message: 'You no longer have access to this organisation',
      });
    }
    if (!membership.permissions.includes(permission)) {
      throw new ForbiddenException({ code: 'forbidden', message: 'Permission denied' });
    }
    return membership;
  }

  async addMember(client: PoolClient, orgId: string, userId: string, role: OrgRole): Promise<void> {
    await this.database.setOrgContext(client, orgId);
    await client.query(
      `insert into memberships (id, org_id, user_id, role, status)
       values ($1, $2, $3, $4, 'active')`,
      [uuidv7(), orgId, userId, role],
    );
  }

  async listForUser(userId: string): Promise<OrganizationMembership[]> {
    return this.database.withUserContext(userId, async (client) => {
      const result = await client.query<MembershipRow>(
        `select m.org_id, o.name, m.role, m.status
           from memberships m
           join organizations o on o.id = m.org_id
          where m.user_id = $1
          order by m.created_at asc`,
        [userId],
      );
      return result.rows.map((row) => ({
        organizationId: row.org_id,
        name: row.name,
        role: row.role,
        status: row.status,
        permissions: permissionsForRole(row.role),
      }));
    });
  }
}
