import { Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';
import { v7 as uuidv7 } from 'uuid';

import { DatabaseService } from '../../../platform/database/database.service';
import {
  type OrganizationMembership,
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
