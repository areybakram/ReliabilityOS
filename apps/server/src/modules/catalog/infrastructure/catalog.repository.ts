import { Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';

import type { Severity } from '../../../platform/domain/severity';
import type {
  ClientRecord,
  Criticality,
  DependencyEdge,
  ProjectRecord,
  ServiceRecord,
  SlaTarget,
} from '../domain/catalog';

interface ClientRow {
  id: string;
  name: string;
  archived_at: Date | null;
  created_at: Date;
  updated_at: Date;
}

interface TargetRow {
  client_id: string;
  severity: Severity;
  ack_minutes: number;
  resolve_minutes: number;
}

interface ProjectRow {
  id: string;
  client_id: string;
  client_name: string;
  name: string;
  archived_at: Date | null;
}

interface ServiceRow {
  id: string;
  client_id: string;
  client_name: string;
  project_id: string;
  project_name: string;
  name: string;
  description: string | null;
  type: string;
  criticality: Criticality;
  owner_team: string | null;
  environment: string;
  repository_url: string | null;
  dashboard_url: string | null;
  runbook_url: string | null;
  escalation_policy_id: string | null;
  auto_resolve: boolean;
  archived_at: Date | null;
  created_at: Date;
  updated_at: Date;
}

@Injectable()
export class CatalogRepository {
  async insertClient(
    client: PoolClient,
    record: { id: string; orgId: string; name: string; now: Date },
  ): Promise<void> {
    await client.query(
      `insert into clients (id, org_id, name, created_at, updated_at)
       values ($1, $2, $3, $4, $4)`,
      [record.id, record.orgId, record.name, record.now],
    );
  }

  async updateClient(
    client: PoolClient,
    input: { orgId: string; clientId: string; name: string; now: Date },
  ): Promise<boolean> {
    const result = await client.query(
      `update clients set name = $3, updated_at = $4
        where id = $1 and org_id = $2 and archived_at is null`,
      [input.clientId, input.orgId, input.name, input.now],
    );
    return result.rowCount === 1;
  }

  async upsertTargets(
    client: PoolClient,
    input: { orgId: string; clientId: string; targets: readonly SlaTarget[]; now: Date },
  ): Promise<void> {
    for (const target of input.targets) {
      await client.query(
        `insert into client_sla_targets
           (id, org_id, client_id, severity, ack_minutes, resolve_minutes, created_at, updated_at)
         values (gen_random_uuid(), $1, $2, $3, $4, $5, $6, $6)
         on conflict (client_id, severity) do update
           set ack_minutes = excluded.ack_minutes,
               resolve_minutes = excluded.resolve_minutes,
               updated_at = excluded.updated_at`,
        [
          input.orgId,
          input.clientId,
          target.severity,
          target.ackMinutes,
          target.resolveMinutes,
          input.now,
        ],
      );
    }
  }

  async findClient(
    client: PoolClient,
    orgId: string,
    clientId: string,
  ): Promise<ClientRecord | null> {
    const result = await client.query<ClientRow>(
      `select id, name, archived_at, created_at, updated_at
         from clients where id = $1 and org_id = $2`,
      [clientId, orgId],
    );
    const row = result.rows[0];
    if (row === undefined) {
      return null;
    }
    const targets = await client.query<TargetRow>(
      `select client_id, severity, ack_minutes, resolve_minutes
         from client_sla_targets where client_id = $1 and org_id = $2
        order by severity`,
      [clientId, orgId],
    );
    return {
      id: row.id,
      name: row.name,
      targets: targets.rows.map((target) => ({
        severity: target.severity,
        ackMinutes: target.ack_minutes,
        resolveMinutes: target.resolve_minutes,
      })),
      archivedAt: row.archived_at,
      createdAt: row.created_at,
      updatedAt: row.updated_at,
    };
  }

  async listClients(client: PoolClient, orgId: string): Promise<ClientRecord[]> {
    const result = await client.query<ClientRow>(
      `select id, name, archived_at, created_at, updated_at
         from clients where org_id = $1 and archived_at is null
        order by name asc`,
      [orgId],
    );
    const targets = await client.query<TargetRow>(
      `select client_id, severity, ack_minutes, resolve_minutes
         from client_sla_targets where org_id = $1`,
      [orgId],
    );
    return result.rows.map((row) => ({
      id: row.id,
      name: row.name,
      targets: targets.rows
        .filter((target) => target.client_id === row.id)
        .map((target) => ({
          severity: target.severity,
          ackMinutes: target.ack_minutes,
          resolveMinutes: target.resolve_minutes,
        })),
      archivedAt: row.archived_at,
      createdAt: row.created_at,
      updatedAt: row.updated_at,
    }));
  }

  async insertProject(
    client: PoolClient,
    record: { id: string; orgId: string; clientId: string; name: string; now: Date },
  ): Promise<void> {
    await client.query(
      `insert into projects (id, org_id, client_id, name, created_at, updated_at)
       values ($1, $2, $3, $4, $5, $5)`,
      [record.id, record.orgId, record.clientId, record.name, record.now],
    );
  }

  async countProjects(client: PoolClient, orgId: string, clientId: string): Promise<number> {
    const result = await client.query<{ count: number }>(
      `select count(*)::int as count from projects
        where org_id = $1 and client_id = $2 and archived_at is null`,
      [orgId, clientId],
    );
    return result.rows[0]?.count ?? 0;
  }

  async findProject(
    client: PoolClient,
    orgId: string,
    projectId: string,
  ): Promise<ProjectRecord | null> {
    const result = await client.query<ProjectRow>(
      `select p.id, p.client_id, c.name as client_name, p.name, p.archived_at
         from projects p join clients c on c.id = p.client_id
        where p.id = $1 and p.org_id = $2`,
      [projectId, orgId],
    );
    const row = result.rows[0];
    return row === undefined
      ? null
      : {
          id: row.id,
          clientId: row.client_id,
          clientName: row.client_name,
          name: row.name,
          archivedAt: row.archived_at,
        };
  }

  async insertService(
    client: PoolClient,
    record: {
      id: string;
      orgId: string;
      clientId: string;
      projectId: string;
      name: string;
      description: string | null;
      type: string;
      criticality: Criticality;
      ownerTeam: string | null;
      environment: string;
      repositoryUrl: string | null;
      dashboardUrl: string | null;
      runbookUrl: string | null;
      escalationPolicyId: string | null;
      autoResolve: boolean;
      now: Date;
    },
  ): Promise<void> {
    await client.query(
      `insert into services
         (id, org_id, client_id, project_id, name, description, type, criticality,
          owner_team, environment, repository_url, dashboard_url, runbook_url,
          escalation_policy_id, auto_resolve, created_at, updated_at)
       values ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $16)`,
      [
        record.id,
        record.orgId,
        record.clientId,
        record.projectId,
        record.name,
        record.description,
        record.type,
        record.criticality,
        record.ownerTeam,
        record.environment,
        record.repositoryUrl,
        record.dashboardUrl,
        record.runbookUrl,
        record.escalationPolicyId,
        record.autoResolve,
        record.now,
      ],
    );
  }

  async updateService(
    client: PoolClient,
    input: {
      orgId: string;
      serviceId: string;
      fields: {
        clientId: string;
        projectId: string;
        name: string;
        description: string | null;
        type: string;
        criticality: Criticality;
        ownerTeam: string | null;
        environment: string;
        repositoryUrl: string | null;
        dashboardUrl: string | null;
        runbookUrl: string | null;
        escalationPolicyId: string | null;
        autoResolve: boolean;
      };
      now: Date;
    },
  ): Promise<boolean> {
    const f = input.fields;
    const result = await client.query(
      `update services
          set client_id = $3, project_id = $4, name = $5, description = $6,
              type = $7, criticality = $8, owner_team = $9, environment = $10,
              repository_url = $11, dashboard_url = $12, runbook_url = $13,
              escalation_policy_id = $14, auto_resolve = $15, updated_at = $16
        where id = $1 and org_id = $2 and archived_at is null`,
      [
        input.serviceId,
        input.orgId,
        f.clientId,
        f.projectId,
        f.name,
        f.description,
        f.type,
        f.criticality,
        f.ownerTeam,
        f.environment,
        f.repositoryUrl,
        f.dashboardUrl,
        f.runbookUrl,
        f.escalationPolicyId,
        f.autoResolve,
        input.now,
      ],
    );
    return result.rowCount === 1;
  }

  async archiveService(
    client: PoolClient,
    orgId: string,
    serviceId: string,
    now: Date,
  ): Promise<boolean> {
    const result = await client.query(
      `update services set archived_at = $3, updated_at = $3
        where id = $1 and org_id = $2 and archived_at is null`,
      [serviceId, orgId, now],
    );
    return result.rowCount === 1;
  }

  async findService(
    client: PoolClient,
    orgId: string,
    serviceId: string,
  ): Promise<ServiceRecord | null> {
    const result = await client.query<ServiceRow>(
      `select s.*, c.name as client_name, p.name as project_name
         from services s
         join clients c on c.id = s.client_id
         join projects p on p.id = s.project_id
        where s.id = $1 and s.org_id = $2`,
      [serviceId, orgId],
    );
    const row = result.rows[0];
    return row === undefined ? null : this.mapService(row);
  }

  async nameMaps(
    client: PoolClient,
    orgId: string,
    serviceIds: readonly string[],
    clientIds: readonly string[],
  ): Promise<{ services: Map<string, string>; clients: Map<string, string> }> {
    const services = new Map<string, string>();
    const clients = new Map<string, string>();
    if (serviceIds.length > 0) {
      const serviceRows = await client.query<{ id: string; name: string }>(
        `select id, name from services where org_id = $1 and id = any($2::uuid[])`,
        [orgId, serviceIds],
      );
      for (const row of serviceRows.rows) {
        services.set(row.id, row.name);
      }
    }
    if (clientIds.length > 0) {
      const clientRows = await client.query<{ id: string; name: string }>(
        `select id, name from clients where org_id = $1 and id = any($2::uuid[])`,
        [orgId, clientIds],
      );
      for (const row of clientRows.rows) {
        clients.set(row.id, row.name);
      }
    }
    return { services, clients };
  }

  async findServiceByName(
    client: PoolClient,
    orgId: string,
    name: string,
  ): Promise<ServiceRecord | null> {
    const result = await client.query<ServiceRow>(
      `select s.*, c.name as client_name, p.name as project_name
         from services s
         join clients c on c.id = s.client_id
         join projects p on p.id = s.project_id
        where s.org_id = $1 and lower(s.name) = lower($2) and s.archived_at is null
        limit 1`,
      [orgId, name],
    );
    const row = result.rows[0];
    return row === undefined ? null : this.mapService(row);
  }

  async listServices(
    client: PoolClient,
    orgId: string,
    filters: {
      q: string | null;
      clientId: string | null;
      critical: boolean | null;
      archived: boolean;
      serviceIds: readonly string[] | null;
    },
  ): Promise<ServiceRecord[]> {
    const conditions = ['s.org_id = $1'];
    const parameters: unknown[] = [orgId];
    if (filters.archived) {
      conditions.push('s.archived_at is not null');
    } else {
      conditions.push('s.archived_at is null');
    }
    if (filters.clientId !== null) {
      parameters.push(filters.clientId);
      conditions.push(`s.client_id = $${parameters.length}`);
    }
    if (filters.critical === true) {
      conditions.push(`s.criticality = 'critical'`);
    } else if (filters.critical === false) {
      conditions.push(`s.criticality <> 'critical'`);
    }
    if (filters.q !== null && filters.q.trim().length > 0) {
      parameters.push(`%${filters.q.trim()}%`);
      conditions.push(`(s.name ilike $${parameters.length} or c.name ilike $${parameters.length})`);
    }
    if (filters.serviceIds !== null) {
      if (filters.serviceIds.length === 0) {
        return [];
      }
      parameters.push(filters.serviceIds);
      conditions.push(`s.id = any($${parameters.length}::uuid[])`);
    }
    const result = await client.query<ServiceRow>(
      `select s.*, c.name as client_name, p.name as project_name
         from services s
         join clients c on c.id = s.client_id
         join projects p on p.id = s.project_id
        where ${conditions.join(' and ')}
        order by s.name asc`,
      parameters,
    );
    return result.rows.map((row) => this.mapService(row));
  }

  async replaceDependencies(
    client: PoolClient,
    input: { orgId: string; serviceId: string; dependsOnServiceIds: readonly string[]; now: Date },
  ): Promise<void> {
    await client.query(`delete from service_dependencies where org_id = $1 and service_id = $2`, [
      input.orgId,
      input.serviceId,
    ]);
    for (const targetId of input.dependsOnServiceIds) {
      await client.query(
        `insert into service_dependencies (id, org_id, service_id, depends_on_service_id, created_at)
         values (gen_random_uuid(), $1, $2, $3, $4)
         on conflict do nothing`,
        [input.orgId, input.serviceId, targetId, input.now],
      );
    }
  }

  async listDependencies(client: PoolClient, orgId: string): Promise<DependencyEdge[]> {
    const result = await client.query<{ service_id: string; depends_on_service_id: string }>(
      `select service_id, depends_on_service_id from service_dependencies where org_id = $1`,
      [orgId],
    );
    return result.rows.map((row) => ({
      serviceId: row.service_id,
      dependsOnServiceId: row.depends_on_service_id,
    }));
  }

  private mapService(row: ServiceRow): ServiceRecord {
    return {
      id: row.id,
      clientId: row.client_id,
      clientName: row.client_name,
      projectId: row.project_id,
      projectName: row.project_name,
      name: row.name,
      description: row.description,
      type: row.type,
      criticality: row.criticality,
      ownerTeam: row.owner_team,
      environment: row.environment,
      repositoryUrl: row.repository_url,
      dashboardUrl: row.dashboard_url,
      runbookUrl: row.runbook_url,
      escalationPolicyId: row.escalation_policy_id,
      autoResolve: row.auto_resolve,
      archivedAt: row.archived_at,
      createdAt: row.created_at,
      updatedAt: row.updated_at,
    };
  }
}
