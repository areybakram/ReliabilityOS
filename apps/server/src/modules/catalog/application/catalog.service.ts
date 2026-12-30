import { ConflictException, Inject, Injectable, NotFoundException } from '@nestjs/common';
import { v7 as uuidv7 } from 'uuid';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { DatabaseService } from '../../../platform/database/database.service';
import type { AuthContext } from '../../../platform/security/auth-context';
import { TenancyService } from '../../tenancy/application/tenancy.service';
import type { ClientRecord, ProjectRecord, ServiceRecord, SlaTarget } from '../domain/catalog';
import * as dto from '../interface/catalog.dto';
import { CatalogRepository } from '../infrastructure/catalog.repository';

@Injectable()
export class CatalogService {
  constructor(
    @Inject(APP_CLOCK) private readonly clock: Clock,
    private readonly database: DatabaseService,
    private readonly tenancy: TenancyService,
    private readonly repository: CatalogRepository,
  ) {}

  async createClient(
    auth: AuthContext,
    orgId: string,
    input: dto.CreateClientRequest,
  ): Promise<dto.ClientResponse> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'catalog.manage');
    const now = this.clock.now();
    const id = uuidv7();
    const targets = this.normalizeTargets(input.targets ?? []);
    try {
      await this.database.withOrgContext(orgId, auth.userId, async (client) => {
        await this.repository.insertClient(client, {
          id,
          orgId,
          name: input.name.trim(),
          now,
        });
        if (targets.length > 0) {
          await this.repository.upsertTargets(client, {
            orgId,
            clientId: id,
            targets,
            now,
          });
        }
      });
    } catch (error) {
      this.rethrowUnique(error, 'client_exists', 'Client name already exists');
    }
    const record = await this.getClientOrThrow(orgId, id);
    return this.toClientResponse(record);
  }

  async updateClient(
    auth: AuthContext,
    orgId: string,
    clientId: string,
    input: dto.UpdateClientRequest,
  ): Promise<dto.ClientResponse> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'catalog.manage');
    const now = this.clock.now();
    const existing = await this.getClientOrThrow(orgId, clientId);
    const targets = input.targets === undefined ? null : this.normalizeTargets(input.targets);
    await this.database.withOrgContext(orgId, auth.userId, async (client) => {
      if (input.name !== undefined) {
        const updated = await this.repository.updateClient(client, {
          orgId,
          clientId,
          name: input.name.trim(),
          now,
        });
        if (!updated) {
          throw new NotFoundException({ code: 'client_not_found', message: 'Client not found' });
        }
      }
      if (targets !== null) {
        await client.query('delete from client_sla_targets where client_id = $1 and org_id = $2', [
          clientId,
          orgId,
        ]);
        if (targets.length > 0) {
          await this.repository.upsertTargets(client, { orgId, clientId, targets, now });
        }
      }
    });
    return this.toClientResponse(await this.getClientOrThrow(orgId, existing.id));
  }

  async listClients(auth: AuthContext, orgId: string): Promise<dto.ClientResponse[]> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'service.view');
    const records = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.listClients(client, orgId),
    );
    return records.map((record) => this.toClientResponse(record));
  }

  async createProject(
    auth: AuthContext,
    orgId: string,
    input: dto.CreateProjectRequest,
  ): Promise<dto.ProjectResponse> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'catalog.manage');
    const now = this.clock.now();
    const id = uuidv7();
    try {
      await this.database.withOrgContext(orgId, auth.userId, async (client) => {
        const owner = await this.repository.findClient(client, orgId, input.clientId);
        if (owner === null) {
          throw new NotFoundException({ code: 'client_not_found', message: 'Client not found' });
        }
        await this.repository.insertProject(client, {
          id,
          orgId,
          clientId: input.clientId,
          name: input.name.trim(),
          now,
        });
      });
    } catch (error) {
      this.rethrowUnique(error, 'project_exists', 'Project name already exists for this client');
    }
    return { id, clientId: input.clientId, name: input.name.trim() };
  }

  async createService(
    auth: AuthContext,
    orgId: string,
    input: dto.CreateServiceRequest,
  ): Promise<dto.ServiceAdminResponse> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'catalog.manage');
    const now = this.clock.now();
    const id = uuidv7();
    try {
      await this.database.withOrgContext(orgId, auth.userId, async (client) => {
        await this.assertClientAndProject(client, orgId, input.clientId, input.projectId);
        await this.repository.insertService(client, {
          id,
          orgId,
          clientId: input.clientId,
          projectId: input.projectId,
          name: input.name.trim(),
          description: input.description ?? null,
          type: input.type.trim(),
          criticality: input.criticality,
          ownerTeam: input.ownerTeam ?? null,
          environment: input.environment.trim(),
          repositoryUrl: input.repositoryUrl ?? null,
          dashboardUrl: input.dashboardUrl ?? null,
          runbookUrl: input.runbookUrl ?? null,
          escalationPolicyId: input.escalationPolicyId ?? null,
          autoResolve: input.autoResolve ?? false,
          now,
        });
      });
    } catch (error) {
      this.rethrowUnique(error, 'service_exists', 'Service name already exists');
    }
    const created = await this.getServiceInternal(orgId, id);
    return this.toServiceAdminResponse(created!);
  }

  async updateService(
    auth: AuthContext,
    orgId: string,
    serviceId: string,
    input: dto.UpdateServiceRequest,
  ): Promise<dto.ServiceAdminResponse> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'catalog.manage');
    const now = this.clock.now();
    const existing = await this.getServiceInternal(orgId, serviceId);
    if (existing === null) {
      throw new NotFoundException({ code: 'service_not_found', message: 'Service not found' });
    }
    const clientId = input.clientId ?? existing.clientId;
    const projectId = input.projectId ?? existing.projectId;
    try {
      await this.database.withOrgContext(orgId, auth.userId, async (client) => {
        await this.assertClientAndProject(client, orgId, clientId, projectId);
        const updated = await this.repository.updateService(client, {
          orgId,
          serviceId,
          fields: {
            clientId,
            projectId,
            name: (input.name ?? existing.name).trim(),
            description: input.description ?? existing.description,
            type: (input.type ?? existing.type).trim(),
            criticality: input.criticality ?? existing.criticality,
            ownerTeam: input.ownerTeam ?? existing.ownerTeam,
            environment: (input.environment ?? existing.environment).trim(),
            repositoryUrl: input.repositoryUrl ?? existing.repositoryUrl,
            dashboardUrl: input.dashboardUrl ?? existing.dashboardUrl,
            runbookUrl: input.runbookUrl ?? existing.runbookUrl,
            escalationPolicyId: input.escalationPolicyId ?? existing.escalationPolicyId,
            autoResolve: input.autoResolve ?? existing.autoResolve,
          },
          now,
        });
        if (!updated) {
          throw new NotFoundException({ code: 'service_not_found', message: 'Service not found' });
        }
      });
    } catch (error) {
      this.rethrowUnique(error, 'service_exists', 'Service name already exists');
    }
    const updated = await this.getServiceInternal(orgId, serviceId);
    return this.toServiceAdminResponse(updated!);
  }

  async archiveService(
    auth: AuthContext,
    orgId: string,
    serviceId: string,
  ): Promise<dto.ServiceAdminResponse> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'catalog.manage');
    const now = this.clock.now();
    await this.database.withOrgContext(orgId, auth.userId, async (client) => {
      const archived = await this.repository.archiveService(client, orgId, serviceId, now);
      if (!archived) {
        throw new NotFoundException({ code: 'service_not_found', message: 'Service not found' });
      }
    });
    const record = await this.getServiceInternal(orgId, serviceId);
    return this.toServiceAdminResponse(record!);
  }

  async setDependencies(
    auth: AuthContext,
    orgId: string,
    serviceId: string,
    input: dto.SetDependenciesRequest,
  ): Promise<dto.DependenciesResponse> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'catalog.manage');
    const targets = [...new Set(input.dependsOnServiceIds)];
    if (targets.includes(serviceId)) {
      throw new ConflictException({
        code: 'self_dependency',
        message: 'A service cannot depend on itself',
      });
    }
    const now = this.clock.now();
    await this.database.withOrgContext(orgId, auth.userId, async (client) => {
      const service = await this.repository.findService(client, orgId, serviceId);
      if (service === null) {
        throw new NotFoundException({ code: 'service_not_found', message: 'Service not found' });
      }
      for (const targetId of targets) {
        const target = await this.repository.findService(client, orgId, targetId);
        if (target === null) {
          throw new NotFoundException({
            code: 'dependency_service_not_found',
            message: 'Dependency service not found',
          });
        }
      }
      await this.repository.replaceDependencies(client, {
        orgId,
        serviceId,
        dependsOnServiceIds: targets,
        now,
      });
    });
    return {
      serviceId,
      dependencies: targets.map((dependsOnServiceId) => ({ serviceId, dependsOnServiceId })),
    };
  }

  async getServiceInternal(orgId: string, serviceId: string): Promise<ServiceRecord | null> {
    return this.database.withOrgContext(orgId, null, (client) =>
      this.repository.findService(client, orgId, serviceId),
    );
  }

  async getClientOrThrow(orgId: string, clientId: string): Promise<ClientRecord> {
    const record = await this.database.withOrgContext(orgId, null, (client) =>
      this.repository.findClient(client, orgId, clientId),
    );
    if (record === null) {
      throw new NotFoundException({ code: 'client_not_found', message: 'Client not found' });
    }
    return record;
  }

  async listServiceRecords(
    orgId: string,
    filters: {
      q: string | null;
      clientId: string | null;
      critical: boolean | null;
      archived: boolean;
      serviceIds: readonly string[] | null;
    },
  ): Promise<ServiceRecord[]> {
    return this.database.withOrgContext(orgId, null, (client) =>
      this.repository.listServices(client, orgId, filters),
    );
  }

  async listClientsInternal(orgId: string): Promise<ClientRecord[]> {
    return this.database.withOrgContext(orgId, null, (client) =>
      this.repository.listClients(client, orgId),
    );
  }

  async findServiceByName(orgId: string, name: string): Promise<ServiceRecord | null> {
    return this.database.withOrgContext(orgId, null, (client) =>
      this.repository.findServiceByName(client, orgId, name),
    );
  }

  async getDependencies(
    orgId: string,
  ): Promise<readonly { serviceId: string; dependsOnServiceId: string }[]> {
    return this.database.withOrgContext(orgId, null, (client) =>
      this.repository.listDependencies(client, orgId),
    );
  }

  async getClientTargets(orgId: string, clientId: string): Promise<readonly SlaTarget[]> {
    const client = await this.database.withOrgContext(orgId, null, (dbClient) =>
      this.repository.findClient(dbClient, orgId, clientId),
    );
    return client?.targets ?? [];
  }

  async getNameMaps(
    orgId: string,
    serviceIds: readonly string[],
    clientIds: readonly string[],
  ): Promise<{ services: Map<string, string>; clients: Map<string, string> }> {
    return this.database.withOrgContext(orgId, null, (client) =>
      this.repository.nameMaps(client, orgId, serviceIds, clientIds),
    );
  }

  async countProjects(orgId: string, clientId: string): Promise<number> {
    return this.database.withOrgContext(orgId, null, (client) =>
      this.repository.countProjects(client, orgId, clientId),
    );
  }

  async getServiceAutoResolve(orgId: string, serviceId: string): Promise<boolean> {
    const service = await this.getServiceInternal(orgId, serviceId);
    return service?.autoResolve ?? false;
  }

  private async assertClientAndProject(
    client: import('pg').PoolClient,
    orgId: string,
    clientId: string,
    projectId: string,
  ): Promise<void> {
    const owner = await this.repository.findClient(client, orgId, clientId);
    if (owner === null) {
      throw new NotFoundException({ code: 'client_not_found', message: 'Client not found' });
    }
    const project: ProjectRecord | null = await this.repository.findProject(
      client,
      orgId,
      projectId,
    );
    if (project === null) {
      throw new NotFoundException({ code: 'project_not_found', message: 'Project not found' });
    }
    if (project.clientId !== clientId) {
      throw new ConflictException({
        code: 'project_client_mismatch',
        message: 'Project does not belong to that client',
      });
    }
  }

  private normalizeTargets(input: readonly dto.SlaTargetDto[]): SlaTarget[] {
    const seen = new Set<string>();
    const targets: SlaTarget[] = [];
    for (const target of input) {
      if (seen.has(target.severity)) {
        throw new ConflictException({
          code: 'duplicate_sla_target',
          message: 'Each severity can have one SLA target',
        });
      }
      seen.add(target.severity);
      targets.push({
        severity: target.severity,
        ackMinutes: target.ackMinutes,
        resolveMinutes: target.resolveMinutes,
      });
    }
    return targets;
  }

  private toClientResponse(record: ClientRecord): dto.ClientResponse {
    return {
      id: record.id,
      name: record.name,
      targets: record.targets.map((target) => ({
        severity: target.severity,
        ackMinutes: target.ackMinutes,
        resolveMinutes: target.resolveMinutes,
      })),
      createdAt: record.createdAt,
      updatedAt: record.updatedAt,
    };
  }

  private toServiceAdminResponse(record: ServiceRecord): dto.ServiceAdminResponse {
    return {
      id: record.id,
      name: record.name,
      clientId: record.clientId,
      projectId: record.projectId,
      archived: record.archivedAt !== null,
      createdAt: record.createdAt,
      updatedAt: record.updatedAt,
    };
  }

  private rethrowUnique(error: unknown, code: string, message: string): never {
    if (
      typeof error === 'object' &&
      error !== null &&
      'code' in error &&
      (error as { code?: unknown }).code === '23505'
    ) {
      throw new ConflictException({ code, message });
    }
    throw error;
  }
}
