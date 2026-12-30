import {
  BadRequestException,
  ConflictException,
  Inject,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import type { PoolClient } from 'pg';
import { v7 as uuidv7 } from 'uuid';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { APP_CONFIG, type AppConfig } from '../../../platform/config/config';
import { DatabaseService } from '../../../platform/database/database.service';
import type { Severity } from '../../../platform/domain/severity';
import { IdempotencyService } from '../../../platform/idempotency/idempotency.service';
import type { AuthContext } from '../../../platform/security/auth-context';
import { CatalogService } from '../../catalog/application/catalog.service';
import type { ClientRecord, ServiceRecord } from '../../catalog/domain/catalog';
import { AuthService } from '../../identity/application/auth.service';
import { TenancyService } from '../../tenancy/application/tenancy.service';
import type { IncidentRecord, IncidentStatus, TimelineEventRecord } from '../domain/incident';
import { IncidentsRepository } from '../infrastructure/incidents.repository';
import * as dto from '../interface/incidents.dto';

class VersionConflict extends Error {
  constructor(readonly record: IncidentRecord) {
    super('Incident version conflict');
  }
}

interface UserRef {
  readonly id: string;
  readonly fullName: string;
}

function encodeCursor(value: Record<string, string>): string {
  return Buffer.from(JSON.stringify(value), 'utf8').toString('base64url');
}

function decodeCursor(raw: string): Record<string, string> {
  try {
    const parsed: unknown = JSON.parse(Buffer.from(raw, 'base64url').toString('utf8'));
    if (typeof parsed === 'object' && parsed !== null) {
      const result: Record<string, string> = {};
      for (const [key, value] of Object.entries(parsed)) {
        if (typeof value === 'string') {
          result[key] = value;
        }
      }
      return result;
    }
  } catch {
    // fall through
  }
  throw new BadRequestException({ code: 'invalid_cursor', message: 'Invalid cursor' });
}

function parseIfMatch(raw: string | undefined): number {
  if (raw === undefined || raw.trim() === '') {
    throw new BadRequestException({
      code: 'version_required',
      message: 'If-Match header with the incident version is required',
    });
  }
  const match = /^"?([0-9]+)"?$/.exec(raw.trim());
  if (match === null) {
    throw new BadRequestException({ code: 'invalid_version', message: 'Invalid If-Match header' });
  }
  return Number(match[1]);
}

@Injectable()
export class IncidentsService {
  constructor(
    @Inject(APP_CLOCK) private readonly clock: Clock,
    @Inject(APP_CONFIG) private readonly config: AppConfig,
    private readonly database: DatabaseService,
    private readonly tenancy: TenancyService,
    private readonly catalog: CatalogService,
    private readonly authService: AuthService,
    private readonly idempotency: IdempotencyService,
    private readonly repository: IncidentsRepository,
  ) {}

  async declare(
    auth: AuthContext,
    orgId: string,
    input: dto.CreateIncidentRequest,
    idempotencyKey: string | undefined,
  ): Promise<dto.IncidentDetailDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'incident.declare');
    if (input.pageOnCall) {
      throw new BadRequestException({
        code: 'paging_unavailable',
        message: 'Paging is not available in Stage C; pageOnCall must be false',
      });
    }
    const key = this.idempotency.validateKey(idempotencyKey);
    const service = await this.catalog.getServiceInternal(orgId, input.serviceId);
    if (service === null || service.archivedAt !== null) {
      throw new NotFoundException({ code: 'service_not_found', message: 'Service not found' });
    }
    const clientRecord = await this.catalog.getClientOrThrow(orgId, service.clientId);
    const actorRef = await this.getUserRef(auth.userId);
    const now = this.clock.now();
    const requestHash = this.idempotency.hashRequest({
      action: 'declare',
      orgId,
      input,
    });
    return this.database.withOrgContext(orgId, auth.userId, (tx) =>
      this.idempotency.execute(
        tx,
        { orgId, scope: 'incident.create', key, requestHash },
        async (tx) => {
          const id = uuidv7();
          const number = await this.repository.nextNumber(tx, orgId);
          const record = await this.repository.insertIncident(tx, {
            id,
            orgId,
            number,
            title: input.title.trim(),
            description: input.description.trim(),
            status: 'triggered',
            severity: input.severity,
            serviceId: service.id,
            clientId: service.clientId,
            environment: service.environment,
            integrationId: null,
            dedupKey: null,
            createdByType: 'user',
            createdByUserId: auth.userId,
            createdAt: now,
          });
          await this.appendTimeline(tx, {
            orgId,
            incidentId: record.id,
            type: 'created',
            actorType: 'user',
            actorUserId: auth.userId,
            toStatus: 'triggered',
            toSeverity: record.severity,
            now,
          });
          return this.toDetailDto(record, service, clientRecord, actorRef, now);
        },
      ),
    );
  }

  acknowledge(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    idempotencyKey: string | undefined,
    ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.action(
      auth,
      orgId,
      incidentId,
      'acknowledge',
      idempotencyKey,
      ifMatch,
      {},
      (tx, record, actorRef, now) => this.acknowledgeAction(tx, orgId, record, actorRef, now),
    );
  }

  assign(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    input: dto.AssignRequest,
    idempotencyKey: string | undefined,
    ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.action(
      auth,
      orgId,
      incidentId,
      'assign',
      idempotencyKey,
      ifMatch,
      input,
      async (tx, record, actorRef, now) => {
        await this.assertMember(orgId, input.assigneeUserId);
        const targetRef = await this.getUserRef(input.assigneeUserId);
        const updated = await this.repository.assign(
          tx,
          orgId,
          record.id,
          input.assigneeUserId,
          now,
        );
        const timeline = await this.appendTimeline(tx, {
          orgId,
          incidentId: record.id,
          type: 'assigned',
          actorType: 'user',
          actorUserId: auth.userId,
          targetUserId: input.assigneeUserId,
          now,
        });
        return this.mutationResult(orgId, updated, timeline, actorRef, targetRef, now);
      },
    );
  }

  changeSeverity(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    input: dto.ChangeSeverityRequest,
    idempotencyKey: string | undefined,
    ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.action(
      auth,
      orgId,
      incidentId,
      'severity',
      idempotencyKey,
      ifMatch,
      input,
      async (tx, record, actorRef, now) => {
        const updated = await this.repository.changeSeverity(
          tx,
          orgId,
          record.id,
          input.severity,
          now,
        );
        const timeline = await this.appendTimeline(tx, {
          orgId,
          incidentId: record.id,
          type: 'severity_changed',
          actorType: 'user',
          actorUserId: auth.userId,
          fromSeverity: record.severity,
          toSeverity: input.severity,
          now,
        });
        return this.mutationResult(orgId, updated, timeline, actorRef, null, now);
      },
    );
  }

  addNote(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    input: dto.AddNoteRequest,
    idempotencyKey: string | undefined,
    ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.action(
      auth,
      orgId,
      incidentId,
      'note',
      idempotencyKey,
      ifMatch,
      input,
      async (tx, record, actorRef, now) => {
        const updated = await this.repository.touchVersion(tx, orgId, record.id, now);
        const timeline = await this.appendTimeline(tx, {
          orgId,
          incidentId: record.id,
          type: 'note',
          actorType: 'user',
          actorUserId: auth.userId,
          note: input.body.trim(),
          now,
        });
        return this.mutationResult(orgId, updated, timeline, actorRef, null, now);
      },
    );
  }

  merge(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    input: dto.MergeRequest,
    idempotencyKey: string | undefined,
    ifMatch: string | undefined,
  ): Promise<dto.MergeResultDto> {
    return this.action(
      auth,
      orgId,
      incidentId,
      'merge',
      idempotencyKey,
      ifMatch,
      input,
      async (tx, _surviving, _actorRef, now) => {
        if (input.duplicateIncidentId === incidentId) {
          throw new ConflictException({
            code: 'merge_self',
            message: 'Cannot merge an incident into itself',
          });
        }
        const locked = await this.repository.lockIncidents(tx, orgId, [
          incidentId,
          input.duplicateIncidentId,
        ]);
        const duplicate = locked.find((item) => item.id === input.duplicateIncidentId);
        if (duplicate === undefined) {
          throw new NotFoundException({
            code: 'incident_not_found',
            message: 'Duplicate incident not found',
          });
        }
        if (duplicate.status === 'resolved' || duplicate.mergedIntoIncidentId !== null) {
          throw new ConflictException({
            code: 'incident_not_mergeable',
            message: 'Duplicate incident is already resolved or merged',
          });
        }
        const survivingUpdated = await this.repository.touchVersion(tx, orgId, incidentId, now);
        await this.repository.markMerged(tx, orgId, duplicate.id, incidentId, now);
        await this.appendTimeline(tx, {
          orgId,
          incidentId,
          type: 'merged',
          actorType: 'user',
          actorUserId: auth.userId,
          mergedIncidentId: duplicate.id,
          now,
        });
        await this.appendTimeline(tx, {
          orgId,
          incidentId: duplicate.id,
          type: 'merged',
          actorType: 'user',
          actorUserId: auth.userId,
          mergedIncidentId: incidentId,
          now,
        });
        return {
          serverNow: now,
          survivingIncident: await this.toActionStateForOrg(orgId, survivingUpdated, now),
          mergedIncidentId: duplicate.id,
          mergedIncidentNumber: duplicate.number,
        };
      },
    );
  }

  resolve(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    input: dto.NoteOnlyRequest,
    idempotencyKey: string | undefined,
    ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.action(
      auth,
      orgId,
      incidentId,
      'resolve',
      idempotencyKey,
      ifMatch,
      input,
      async (tx, record, actorRef, now) => {
        if (record.status === 'resolved') {
          throw new ConflictException({
            code: 'invalid_transition',
            message: 'Incident is already resolved',
          });
        }
        const updated = await this.repository.resolve(tx, orgId, record.id, now);
        const timeline = await this.appendTimeline(tx, {
          orgId,
          incidentId: record.id,
          type: 'resolved',
          actorType: 'user',
          actorUserId: auth.userId,
          note: input.note ?? null,
          fromStatus: record.status,
          toStatus: 'resolved',
          now,
        });
        return this.mutationResult(orgId, updated, timeline, actorRef, null, now);
      },
    );
  }

  reopen(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    input: dto.NoteOnlyRequest,
    idempotencyKey: string | undefined,
    ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.action(
      auth,
      orgId,
      incidentId,
      'reopen',
      idempotencyKey,
      ifMatch,
      input,
      async (tx, record, actorRef, now) => {
        if (record.status !== 'resolved') {
          throw new ConflictException({
            code: 'invalid_transition',
            message: 'Only a resolved incident can be reopened',
          });
        }
        const updated = await this.repository.reopen(tx, orgId, record.id, now);
        const timeline = await this.appendTimeline(tx, {
          orgId,
          incidentId: record.id,
          type: 'reopened',
          actorType: 'user',
          actorUserId: auth.userId,
          note: input.note ?? null,
          fromStatus: 'resolved',
          toStatus: 'triggered',
          now,
        });
        return this.mutationResult(orgId, updated, timeline, actorRef, null, now);
      },
    );
  }

  async listIncidents(
    auth: AuthContext,
    orgId: string,
    query: dto.IncidentListQueryDto,
  ): Promise<dto.IncidentPageDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'incident.view');
    const limit = query.limit ?? 30;
    let cursorCreatedAt: Date | null = null;
    let cursorId: string | null = null;
    if (query.cursor !== undefined && query.cursor.length > 0) {
      const cursor = decodeCursor(query.cursor);
      cursorCreatedAt = new Date(cursor.createdAt ?? '');
      cursorId = cursor.id ?? null;
      if (Number.isNaN(cursorCreatedAt.getTime()) || cursorId === null) {
        throw new BadRequestException({ code: 'invalid_cursor', message: 'Invalid cursor' });
      }
    }
    const qServiceIds =
      query.q !== undefined && query.q.trim().length > 0
        ? (
            await this.catalog.listServiceRecords(orgId, {
              q: query.q,
              clientId: null,
              critical: null,
              archived: false,
              serviceIds: null,
            })
          ).map((service) => service.id)
        : [];
    const rows = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.listIncidents(client, orgId, {
        statuses: query.status ?? [],
        severities: query.severity ?? [],
        serviceId: query.serviceId ?? null,
        clientId: query.clientId ?? null,
        q: query.q ?? null,
        qServiceIds,
        cursorCreatedAt,
        cursorId,
        limit: limit + 1,
      }),
    );
    const hasMore = rows.length > limit;
    const page = rows.slice(0, limit);
    const summaries = await this.toSummaries(orgId, page);
    const last = page[page.length - 1];
    return {
      serverNow: this.clock.now(),
      items: summaries,
      hasMore,
      nextCursor:
        hasMore && last !== undefined
          ? encodeCursor({ createdAt: last.createdAt.toISOString(), id: last.id })
          : null,
    };
  }

  async filterOptions(auth: AuthContext, orgId: string): Promise<dto.IncidentFilterOptionsDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'incident.view');
    const clients = await this.catalog.listClientsInternal(orgId);
    const services = await this.catalog.listServiceRecords(orgId, {
      q: null,
      clientId: null,
      critical: null,
      archived: false,
      serviceIds: null,
    });
    return {
      clients: clients.map((client) => ({ id: client.id, name: client.name })),
      services: services.map((service) => ({
        id: service.id,
        name: service.name,
        clientId: service.clientId,
      })),
    };
  }

  async getIncident(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
  ): Promise<dto.IncidentDetailDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'incident.view');
    const record = await this.getIncidentOrThrow(orgId, incidentId);
    return this.toDetailDtoForRecord(orgId, record, this.clock.now());
  }

  async listTimeline(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    query: dto.TimelineQueryDto,
  ): Promise<dto.TimelinePageDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'incident.view');
    await this.getIncidentOrThrow(orgId, incidentId);
    const limit = query.limit ?? 30;
    let cursorSeq: number | null = null;
    if (query.cursor !== undefined && query.cursor.length > 0) {
      const cursor = decodeCursor(query.cursor);
      const parsed = Number(cursor.seq ?? '');
      if (!Number.isInteger(parsed) || parsed < 1) {
        throw new BadRequestException({ code: 'invalid_cursor', message: 'Invalid cursor' });
      }
      cursorSeq = parsed;
    }
    const rows = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.listTimeline(client, orgId, incidentId, cursorSeq, limit + 1),
    );
    const hasMore = rows.length > limit;
    const page = rows.slice(0, limit);
    const ds = await this.toTimelineDtos(orgId, page);
    const last = page[page.length - 1];
    return {
      serverNow: this.clock.now(),
      items: ds,
      hasMore,
      nextCursor: hasMore && last !== undefined ? encodeCursor({ seq: String(last.seq) }) : null,
    };
  }

  async getResponders(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
  ): Promise<dto.RespondersViewDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'incident.view');
    const incident = await this.getIncidentOrThrow(orgId, incidentId);
    const responders = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.listResponders(client, orgId, incidentId),
    );
    const refs = await this.userRefs(responders.map((responder) => responder.userId));
    return {
      serverNow: this.clock.now(),
      incidentVersion: incident.version,
      items: responders.map((responder) => ({
        user: this.refDto(
          refs.get(responder.userId) ?? { id: responder.userId, fullName: 'Unknown user' },
        ),
        role: responder.role,
        joinedAt: responder.joinedAt,
      })),
    };
  }

  async upsertResponder(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    userId: string,
    input: dto.ResponderUpsertRequest,
    idempotencyKey: string | undefined,
    ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.action(
      auth,
      orgId,
      incidentId,
      'responder',
      idempotencyKey,
      ifMatch,
      { userId, ...input },
      async (tx, _record, actorRef, now) => {
        await this.assertMember(orgId, userId);
        const targetRef = await this.getUserRef(userId);
        await this.repository.upsertResponder(tx, orgId, incidentId, userId, input.role, now);
        const updated = await this.repository.touchVersion(tx, orgId, incidentId, now);
        return this.mutationResult(orgId, updated, null, actorRef, targetRef, now);
      },
    );
  }

  async listServicesView(
    auth: AuthContext,
    orgId: string,
    query: dto.ServiceListQueryDto,
  ): Promise<dto.ServiceListResponseDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'service.view');
    const limit = Math.min(query.limit ?? 30, 100);
    const openServiceIds = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.listOpenServiceIds(client, orgId),
    );
    const openSet = new Set(openServiceIds);
    const records = await this.catalog.listServiceRecords(orgId, {
      q: query.q ?? null,
      clientId: query.clientId ?? null,
      critical: query.critical ?? null,
      archived: query.archived ?? false,
      serviceIds: null,
    });
    const filtered = records.filter((service) => {
      if (query.openIncident === true) {
        return openSet.has(service.id);
      }
      if (query.openIncident === false) {
        return !openSet.has(service.id);
      }
      return true;
    });
    let start = 0;
    if (query.cursor !== undefined && query.cursor.length > 0) {
      const cursor = decodeCursor(query.cursor);
      const name = cursor.name ?? '';
      const id = cursor.id ?? '';
      const index = filtered.findIndex(
        (service) => service.name > name || (service.name === name && service.id > id),
      );
      start = index === -1 ? filtered.length : index;
    }
    const page = filtered.slice(start, start + limit + 1);
    const hasMore = page.length > limit;
    const items = page.slice(0, limit);
    const allOpen = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.listOpenForServices(
        client,
        orgId,
        records.map((service) => service.id),
      ),
    );
    const openByService = new Map<string, IncidentRecord>();
    for (const incident of allOpen) {
      if (!openByService.has(incident.serviceId)) {
        openByService.set(incident.serviceId, incident);
      }
    }
    const allServices = await this.catalog.listServiceRecords(orgId, {
      q: null,
      clientId: null,
      critical: null,
      archived: false,
      serviceIds: null,
    });
    const counts = { SEV1: 0, SEV2: 0, SEV3: 0, SEV4: 0 };
    let noOpenIncident = 0;
    for (const service of allServices) {
      const open = openByService.get(service.id);
      if (open === undefined) {
        noOpenIncident++;
      } else {
        counts[open.severity]++;
      }
    }
    const summaries: dto.ServiceSummaryDto[] = items.map((service) => {
      const open = openByService.get(service.id);
      return {
        id: service.id,
        name: service.name,
        client: { id: service.clientId, name: service.clientName },
        criticality: service.criticality,
        environment: service.environment,
        openIncident:
          open === undefined
            ? null
            : { id: open.id, number: open.number, severity: open.severity, status: open.status },
      };
    });
    const last = items[items.length - 1];
    return {
      serverNow: this.clock.now(),
      summary: {
        totalServices: allServices.length,
        clientCount: new Set(allServices.map((service) => service.clientId)).size,
        noOpenIncident,
        openBySeverity: counts,
      },
      items: summaries,
      hasMore,
      nextCursor:
        hasMore && last !== undefined ? encodeCursor({ name: last.name, id: last.id }) : null,
    };
  }

  async getServiceView(
    auth: AuthContext,
    orgId: string,
    serviceId: string,
  ): Promise<dto.ServiceDetailDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'service.view');
    const service = await this.getServiceOrThrow(orgId, serviceId);
    const edges = await this.catalog.getDependencies(orgId);
    const relations: { id: string; direction: 'depends_on' | 'depended_by' }[] = [];
    for (const edge of edges) {
      if (edge.serviceId === serviceId) {
        relations.push({ id: edge.dependsOnServiceId, direction: 'depends_on' });
      } else if (edge.dependsOnServiceId === serviceId) {
        relations.push({ id: edge.serviceId, direction: 'depended_by' });
      }
    }
    const relatedServices = await Promise.all(
      relations.map(async (relation) => ({
        relation,
        service: await this.catalog.getServiceInternal(orgId, relation.id),
      })),
    );
    const open = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.listOpenForService(client, orgId, serviceId, 10),
    );
    const openSummaries = await this.toSummaries(orgId, open);
    return {
      serverNow: this.clock.now(),
      id: service.id,
      name: service.name,
      description: service.description,
      client: { id: service.clientId, name: service.clientName },
      project: { id: service.projectId, name: service.projectName },
      ownerTeam: service.ownerTeam,
      criticality: service.criticality,
      environment: service.environment,
      links: {
        repository: service.repositoryUrl,
        dashboard: service.dashboardUrl,
        runbook: service.runbookUrl,
      },
      escalationPolicy: null,
      dependencies: relatedServices
        .filter((entry) => entry.service !== null)
        .map((entry) => ({
          id: entry.service!.id,
          name: entry.service!.name,
          direction: entry.relation.direction,
        })),
      openIncidents: openSummaries,
    };
  }

  async getClientView(
    auth: AuthContext,
    orgId: string,
    clientId: string,
  ): Promise<dto.ClientDetailDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'service.view');
    const client = await this.catalog.getClientOrThrow(orgId, clientId);
    const services = await this.catalog.listServiceRecords(orgId, {
      q: null,
      clientId,
      critical: null,
      archived: false,
      serviceIds: null,
    });
    const projectCount = await this.catalog.countProjects(orgId, clientId);
    const now = this.clock.now();
    const periodStart = new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), 1));
    const periodEnd = new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth() + 1, 1));
    const sixMonthsStart = new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth() - 5, 1));
    const monthCounts = await this.database.withOrgContext(orgId, auth.userId, (dbClient) =>
      this.repository.countsByMonth(dbClient, orgId, clientId, sixMonthsStart),
    );
    const periodIncidents = await this.database.withOrgContext(orgId, auth.userId, (dbClient) =>
      this.repository.listForClientPeriod(dbClient, orgId, clientId, periodStart, periodEnd),
    );
    const targetsBySeverity = new Map(client.targets.map((target) => [target.severity, target]));
    let met = 0;
    for (const incident of periodIncidents) {
      const target = targetsBySeverity.get(incident.severity);
      if (target === undefined) {
        continue;
      }
      const ackDeadline = incident.createdAt.getTime() + target.ackMinutes * 60_000;
      const resolveDeadline = incident.createdAt.getTime() + target.resolveMinutes * 60_000;
      const ackMet =
        incident.acknowledgedAt !== null && incident.acknowledgedAt.getTime() <= ackDeadline;
      const resolveMet =
        incident.resolvedAt !== null && incident.resolvedAt.getTime() <= resolveDeadline;
      if (ackMet && resolveMet) {
        met++;
      }
    }
    const total = periodIncidents.length;
    return {
      serverNow: now,
      id: client.id,
      name: client.name,
      projectCount,
      serviceCount: services.length,
      targets: client.targets.map((target) => ({
        severity: target.severity,
        ackMinutes: target.ackMinutes,
        resolveMinutes: target.resolveMinutes,
      })),
      targetsMet: {
        periodStart,
        periodEnd,
        met,
        total,
        percent: total === 0 ? 100 : Math.round((met / total) * 1000) / 10,
      },
      incidentsByMonth: monthCounts,
      report: null,
    };
  }

  async onAlertFiring(input: {
    readonly orgId: string;
    readonly integrationId: string;
    readonly dedupKey: string;
    readonly serviceId: string;
    readonly title: string;
    readonly description: string;
    readonly severity: Severity;
    readonly alertId: string;
  }): Promise<{ incidentId: string; created: boolean }> {
    const service = await this.catalog.getServiceInternal(input.orgId, input.serviceId);
    if (service === null) {
      throw new NotFoundException({ code: 'service_not_found', message: 'Service not found' });
    }
    const now = this.clock.now();
    const reopenSince = new Date(
      now.getTime() - this.config.incidents.reopenWindowMinutes * 60_000,
    );
    try {
      return await this.database.withOrgContext(input.orgId, null, async (client) => {
        const existing = await this.repository.findOpenByDedup(
          client,
          input.orgId,
          input.integrationId,
          input.dedupKey,
        );
        if (existing !== null) {
          return { incidentId: existing.id, created: false };
        }
        const recent = await this.repository.findRecentResolvedByDedup(
          client,
          input.orgId,
          input.integrationId,
          input.dedupKey,
          reopenSince,
        );
        if (recent !== null) {
          await this.repository.reopen(client, input.orgId, recent.id, now);
          await this.appendTimeline(client, {
            orgId: input.orgId,
            incidentId: recent.id,
            type: 'reopened',
            actorType: 'system',
            actorUserId: null,
            fromStatus: 'resolved',
            toStatus: 'triggered',
            now,
          });
          return { incidentId: recent.id, created: false };
        }
        const id = uuidv7();
        const number = await this.repository.nextNumber(client, input.orgId);
        const record = await this.repository.insertIncident(client, {
          id,
          orgId: input.orgId,
          number,
          title: input.title,
          description: input.description,
          status: 'triggered',
          severity: input.severity,
          serviceId: service.id,
          clientId: service.clientId,
          environment: service.environment,
          integrationId: input.integrationId,
          dedupKey: input.dedupKey,
          createdByType: 'alert',
          createdByUserId: null,
          createdAt: now,
        });
        await this.appendTimeline(client, {
          orgId: input.orgId,
          incidentId: record.id,
          type: 'created',
          actorType: 'system',
          actorUserId: null,
          toStatus: 'triggered',
          toSeverity: record.severity,
          now,
        });
        return { incidentId: record.id, created: true };
      });
    } catch (error) {
      if (
        typeof error === 'object' &&
        error !== null &&
        'code' in error &&
        (error as { code?: unknown }).code === '23505'
      ) {
        const existing = await this.database.withOrgContext(input.orgId, null, (client) =>
          this.repository.findOpenByDedup(client, input.orgId, input.integrationId, input.dedupKey),
        );
        if (existing !== null) {
          return { incidentId: existing.id, created: false };
        }
      }
      throw error;
    }
  }

  async recordAlertLinked(orgId: string, incidentId: string): Promise<void> {
    const now = this.clock.now();
    await this.database.withOrgContext(orgId, null, async (client) => {
      const incident = await this.repository.lockIncident(client, orgId, incidentId);
      if (incident === null) {
        return;
      }
      await this.appendTimeline(client, {
        orgId,
        incidentId,
        type: 'alert_added',
        actorType: 'provider',
        actorUserId: null,
        note: null,
        now,
      });
    });
  }

  async handleAlertResolution(
    orgId: string,
    incidentId: string,
    allResolved: boolean,
  ): Promise<void> {
    if (!allResolved) {
      return;
    }
    const incident = await this.database.withOrgContext(orgId, null, (client) =>
      this.repository.findIncident(client, orgId, incidentId),
    );
    if (incident === null || incident.status === 'resolved') {
      return;
    }
    const autoResolve = await this.catalog.getServiceAutoResolve(orgId, incident.serviceId);
    if (!autoResolve) {
      return;
    }
    const now = this.clock.now();
    await this.database.withOrgContext(orgId, null, async (client) => {
      const locked = await this.repository.lockIncident(client, orgId, incidentId);
      if (locked === null || locked.status === 'resolved') {
        return;
      }
      await this.repository.resolve(client, orgId, incidentId, now);
      await this.appendTimeline(client, {
        orgId,
        incidentId,
        type: 'resolved',
        actorType: 'system',
        actorUserId: null,
        fromStatus: locked.status,
        toStatus: 'resolved',
        now,
      });
    });
  }

  async ensureIncidentExists(orgId: string, incidentId: string): Promise<void> {
    await this.getIncidentOrThrow(orgId, incidentId);
  }

  private async action<T>(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    actionName: string,
    idempotencyKey: string | undefined,
    ifMatch: string | undefined,
    payload: unknown,
    operation: (
      client: PoolClient,
      record: IncidentRecord,
      actorRef: UserRef,
      now: Date,
    ) => Promise<T>,
  ): Promise<T> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'incident.respond');
    const key = this.idempotency.validateKey(idempotencyKey);
    const version = parseIfMatch(ifMatch);
    const actorRef = await this.getUserRef(auth.userId);
    const requestHash = this.idempotency.hashRequest({
      orgId,
      incidentId,
      action: actionName,
      version,
      payload,
    });
    const now = this.clock.now();
    try {
      return await this.database.withOrgContext(orgId, auth.userId, (client) =>
        this.idempotency.execute(
          client,
          { orgId, scope: `incident.${actionName}`, key, requestHash },
          async (tx) => {
            const record = await this.repository.lockIncident(tx, orgId, incidentId);
            if (record === null) {
              throw new NotFoundException({
                code: 'incident_not_found',
                message: 'Incident not found',
              });
            }
            if (record.version !== version) {
              throw new VersionConflict(record);
            }
            return operation(tx, record, actorRef, now);
          },
        ),
      );
    } catch (error) {
      if (error instanceof VersionConflict) {
        const state = await this.toActionStateForOrg(orgId, error.record, this.clock.now());
        throw new ConflictException({
          code: 'version_conflict',
          message: 'Incident version changed; refetch and reconcile',
          details: { current: state },
        });
      }
      throw error;
    }
  }

  private async acknowledgeAction(
    tx: PoolClient,
    orgId: string,
    record: IncidentRecord,
    actorRef: UserRef,
    now: Date,
  ): Promise<dto.IncidentMutationResultDto> {
    if (record.status === 'resolved') {
      throw new ConflictException({
        code: 'invalid_transition',
        message: 'Resolved incident cannot be acknowledged',
      });
    }
    if (record.acknowledgedAt !== null) {
      return this.mutationResult(orgId, record, null, actorRef, null, now);
    }
    const updated = await this.repository.acknowledge(tx, orgId, record.id, actorRef.id, now);
    const timeline = await this.appendTimeline(tx, {
      orgId,
      incidentId: record.id,
      type: 'acknowledged',
      actorType: 'user',
      actorUserId: actorRef.id,
      fromStatus: record.status,
      toStatus: updated.status,
      now,
    });
    return this.mutationResult(orgId, updated, timeline, actorRef, null, now);
  }

  private async appendTimeline(
    client: PoolClient,
    input: {
      orgId: string;
      incidentId: string;
      type: TimelineEventRecord['type'];
      actorType: TimelineEventRecord['actorType'];
      actorUserId: string | null;
      note?: string | null;
      fromStatus?: IncidentStatus | null;
      toStatus?: IncidentStatus | null;
      fromSeverity?: Severity | null;
      toSeverity?: Severity | null;
      targetUserId?: string | null;
      referenceEventId?: string | null;
      mergedIncidentId?: string | null;
      now: Date;
    },
  ): Promise<TimelineEventRecord> {
    const seq = await this.repository.nextTimelineSeq(client, input.incidentId);
    return this.repository.insertTimeline(client, {
      id: uuidv7(),
      orgId: input.orgId,
      incidentId: input.incidentId,
      seq,
      type: input.type,
      actorType: input.actorType,
      actorUserId: input.actorUserId,
      note: input.note ?? null,
      fromStatus: input.fromStatus ?? null,
      toStatus: input.toStatus ?? null,
      fromSeverity: input.fromSeverity ?? null,
      toSeverity: input.toSeverity ?? null,
      targetUserId: input.targetUserId ?? null,
      referenceEventId: input.referenceEventId ?? null,
      mergedIncidentId: input.mergedIncidentId ?? null,
      createdAt: input.now,
    });
  }

  private async mutationResult(
    orgId: string,
    record: IncidentRecord,
    timeline: TimelineEventRecord | null,
    actorRef: UserRef,
    targetRef: UserRef | null,
    now: Date,
  ): Promise<dto.IncidentMutationResultDto> {
    return {
      serverNow: now,
      incident: await this.toActionStateForOrg(orgId, record, now),
      timelineEvent: timeline === null ? null : this.toTimelineDto(timeline, actorRef, targetRef),
    };
  }

  private async toActionStateForOrg(
    _orgId: string,
    record: IncidentRecord,
    now: Date,
  ): Promise<dto.IncidentActionStateDto> {
    const refs = await this.userRefs(
      [record.assigneeUserId, record.acknowledgedByUserId].filter(
        (id): id is string => id !== null,
      ),
    );
    return {
      id: record.id,
      number: record.number,
      title: record.title,
      status: record.status,
      severity: record.severity,
      version: record.version,
      assignee: this.optionalRef(record.assigneeUserId, refs),
      acknowledgedAt: record.acknowledgedAt,
      acknowledgedBy: this.optionalRef(record.acknowledgedByUserId, refs),
      mitigatedAt: record.mitigatedAt,
      resolvedAt: record.resolvedAt,
      updatedAt: record.updatedAt,
      serverNow: now,
    };
  }

  private toDetailDto(
    record: IncidentRecord,
    service: ServiceRecord,
    client: ClientRecord,
    actorRef: UserRef,
    now: Date,
  ): dto.IncidentDetailDto {
    return this.buildDetail(record, service, client, actorRef, now);
  }

  private async toDetailDtoForRecord(
    orgId: string,
    record: IncidentRecord,
    now: Date,
  ): Promise<dto.IncidentDetailDto> {
    const service = await this.getServiceOrThrow(orgId, record.serviceId);
    const client = await this.catalog.getClientOrThrow(orgId, record.clientId);
    const refs = await this.userRefs(
      [
        record.createdByUserId,
        record.commanderUserId,
        record.assigneeUserId,
        record.acknowledgedByUserId,
      ].filter((id): id is string => id !== null),
    );
    const createdBy =
      record.createdByUserId === null ? null : (refs.get(record.createdByUserId) ?? null);
    const commander =
      record.commanderUserId === null ? null : (refs.get(record.commanderUserId) ?? null);
    return {
      ...this.toSummaryBase(record, service.name, client.name, refs),
      serverNow: now,
      description: record.description,
      createdByType: record.createdByType,
      createdBy: createdBy === null ? null : this.refDto(createdBy),
      commander: commander === null ? null : this.refDto(commander),
      mitigatedAt: record.mitigatedAt,
      reopenedAt: record.reopenedAt,
      ackTarget: this.targetClock(client, record, true),
      resolveTarget: this.targetClock(client, record, false),
    };
  }

  private buildDetail(
    record: IncidentRecord,
    service: ServiceRecord,
    client: ClientRecord,
    actorRef: UserRef,
    now: Date,
  ): dto.IncidentDetailDto {
    return {
      id: record.id,
      number: record.number,
      title: record.title,
      status: record.status,
      severity: record.severity,
      version: record.version,
      service: { id: service.id, name: service.name },
      client: { id: client.id, name: client.name },
      environment: record.environment,
      createdAt: record.createdAt,
      acknowledgedAt: record.acknowledgedAt,
      resolvedAt: record.resolvedAt,
      assignee: record.assigneeUserId === null ? null : this.refDto(actorRef),
      acknowledgedBy: record.acknowledgedByUserId === null ? null : this.refDto(actorRef),
      serverNow: now,
      description: record.description,
      createdByType: record.createdByType,
      createdBy: this.refDto(actorRef),
      commander: null,
      mitigatedAt: record.mitigatedAt,
      reopenedAt: record.reopenedAt,
      ackTarget: this.targetClock(client, record, true),
      resolveTarget: this.targetClock(client, record, false),
    };
  }

  private targetClock(
    client: ClientRecord,
    record: IncidentRecord,
    ack: boolean,
  ): dto.IncidentTargetClockDto {
    const target = client.targets.find((item) => item.severity === record.severity);
    const minutes = target === undefined ? 0 : ack ? target.ackMinutes : target.resolveMinutes;
    const deadlineAt = new Date(record.createdAt.getTime() + minutes * 60_000);
    const completedAt = ack ? record.acknowledgedAt : record.resolvedAt;
    return {
      targetSeconds: minutes * 60,
      deadlineAt,
      completedAt,
      met: completedAt === null ? null : completedAt.getTime() <= deadlineAt.getTime(),
    };
  }

  private async toSummaries(
    orgId: string,
    records: readonly IncidentRecord[],
  ): Promise<dto.IncidentSummaryDto[]> {
    if (records.length === 0) {
      return [];
    }
    const serviceIds = [...new Set(records.map((record) => record.serviceId))];
    const clientIds = [...new Set(records.map((record) => record.clientId))];
    const names = await this.catalog.getNameMaps(orgId, serviceIds, clientIds);
    const userIds = [
      ...new Set(
        records
          .flatMap((record) => [record.assigneeUserId, record.acknowledgedByUserId])
          .filter((id): id is string => id !== null),
      ),
    ];
    const refs = await this.userRefs(userIds);
    return records.map((record) =>
      this.toSummaryBase(
        record,
        names.services.get(record.serviceId) ?? 'Unknown service',
        names.clients.get(record.clientId) ?? 'Unknown client',
        refs,
      ),
    );
  }

  private toSummaryBase(
    record: IncidentRecord,
    serviceName: string,
    clientName: string,
    refs: Map<string, UserRef>,
  ): dto.IncidentSummaryDto {
    return {
      id: record.id,
      number: record.number,
      title: record.title,
      status: record.status,
      severity: record.severity,
      version: record.version,
      service: { id: record.serviceId, name: serviceName },
      client: { id: record.clientId, name: clientName },
      environment: record.environment,
      createdAt: record.createdAt,
      acknowledgedAt: record.acknowledgedAt,
      resolvedAt: record.resolvedAt,
      assignee: this.optionalRef(record.assigneeUserId, refs),
      acknowledgedBy: this.optionalRef(record.acknowledgedByUserId, refs),
    };
  }

  private async toTimelineDtos(
    _orgId: string,
    records: readonly TimelineEventRecord[],
  ): Promise<dto.TimelineEventDto[]> {
    if (records.length === 0) {
      return [];
    }
    const ids = [
      ...new Set(
        records
          .flatMap((record) => [record.actorUserId, record.targetUserId])
          .filter((id): id is string => id !== null),
      ),
    ];
    const refs = await this.userRefs(ids);
    return records.map((record) => {
      const actor = record.actorUserId === null ? null : (refs.get(record.actorUserId) ?? null);
      const target = record.targetUserId === null ? null : (refs.get(record.targetUserId) ?? null);
      return {
        id: record.id,
        seq: record.seq,
        type: record.type,
        createdAt: record.createdAt,
        actor: { type: record.actorType, user: actor === null ? null : this.refDto(actor) },
        note: record.note,
        fromStatus: record.fromStatus,
        toStatus: record.toStatus,
        fromSeverity: record.fromSeverity,
        toSeverity: record.toSeverity,
        targetUser: target === null ? null : this.refDto(target),
        referenceEventId: record.referenceEventId,
        mergedIncidentId: record.mergedIncidentId,
      };
    });
  }

  private toTimelineDto(
    record: TimelineEventRecord,
    actorRef: UserRef,
    targetRef: UserRef | null,
  ): dto.TimelineEventDto {
    return {
      id: record.id,
      seq: record.seq,
      type: record.type,
      createdAt: record.createdAt,
      actor: {
        type: record.actorType,
        user: record.actorType === 'user' ? this.refDto(actorRef) : null,
      },
      note: record.note,
      fromStatus: record.fromStatus,
      toStatus: record.toStatus,
      fromSeverity: record.fromSeverity,
      toSeverity: record.toSeverity,
      targetUser: targetRef === null ? null : this.refDto(targetRef),
      referenceEventId: record.referenceEventId,
      mergedIncidentId: record.mergedIncidentId,
    };
  }

  private refDto(ref: UserRef): dto.UserRefDto {
    return { id: ref.id, fullName: ref.fullName };
  }

  private optionalRef(id: string | null, refs: Map<string, UserRef>): dto.UserRefDto | null {
    if (id === null) {
      return null;
    }
    const ref = refs.get(id);
    return ref === undefined ? null : this.refDto(ref);
  }

  private async userRefs(ids: readonly string[]): Promise<Map<string, UserRef>> {
    const unique = [...new Set(ids)];
    const summaries = await Promise.all(unique.map((id) => this.authService.getUserSummary(id)));
    const refs = new Map<string, UserRef>();
    for (const summary of summaries) {
      if (summary !== null) {
        refs.set(summary.id, { id: summary.id, fullName: summary.fullName });
      }
    }
    return refs;
  }

  private async getUserRef(userId: string): Promise<UserRef> {
    const summary = await this.authService.getUserSummary(userId);
    if (summary === null) {
      throw new NotFoundException({ code: 'user_not_found', message: 'User not found' });
    }
    return { id: summary.id, fullName: summary.fullName };
  }

  private async assertMember(orgId: string, userId: string): Promise<void> {
    const membership = await this.tenancy.getMembershipForUser(orgId, userId);
    if (membership === null || membership.status !== 'active') {
      throw new BadRequestException({
        code: 'assignee_not_member',
        message: 'User is not an active member of this organisation',
      });
    }
  }

  private async getIncidentOrThrow(orgId: string, incidentId: string): Promise<IncidentRecord> {
    const record = await this.database.withOrgContext(orgId, null, (client) =>
      this.repository.findIncident(client, orgId, incidentId),
    );
    if (record === null) {
      throw new NotFoundException({ code: 'incident_not_found', message: 'Incident not found' });
    }
    return record;
  }

  private async getServiceOrThrow(orgId: string, serviceId: string): Promise<ServiceRecord> {
    const service = await this.catalog.getServiceInternal(orgId, serviceId);
    if (service === null) {
      throw new NotFoundException({ code: 'service_not_found', message: 'Service not found' });
    }
    return service;
  }
}
