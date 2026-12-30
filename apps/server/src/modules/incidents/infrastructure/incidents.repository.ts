import { Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';

import type { Severity } from '../../../platform/domain/severity';
import type {
  IncidentRecord,
  IncidentStatus,
  ResponderRecord,
  ResponderRole,
  TimelineEventRecord,
  TimelineEventType,
} from '../domain/incident';

interface IncidentRow {
  id: string;
  number: number;
  title: string;
  description: string;
  status: string;
  severity: string;
  version: number;
  service_id: string;
  client_id: string;
  environment: string;
  integration_id: string | null;
  dedup_key: string | null;
  created_by_type: string;
  created_by_user_id: string | null;
  commander_user_id: string | null;
  assignee_user_id: string | null;
  acknowledged_at: Date | null;
  acknowledged_by_user_id: string | null;
  mitigated_at: Date | null;
  resolved_at: Date | null;
  reopened_at: Date | null;
  merged_into_incident_id: string | null;
  created_at: Date;
  updated_at: Date;
}

interface TimelineRow {
  id: string;
  incident_id: string;
  seq: number;
  type: string;
  actor_type: string;
  actor_user_id: string | null;
  note: string | null;
  from_status: string | null;
  to_status: string | null;
  from_severity: string | null;
  to_severity: string | null;
  target_user_id: string | null;
  reference_event_id: string | null;
  merged_incident_id: string | null;
  created_at: Date;
}

const incidentColumns = `id, number, title, description, status, severity, version,
  service_id, client_id, environment, integration_id, dedup_key, created_by_type,
  created_by_user_id, commander_user_id, assignee_user_id, acknowledged_at,
  acknowledged_by_user_id, mitigated_at, resolved_at, reopened_at,
  merged_into_incident_id, created_at, updated_at`;

function mapIncident(row: IncidentRow): IncidentRecord {
  return {
    id: row.id,
    number: row.number,
    title: row.title,
    description: row.description,
    status: row.status as IncidentStatus,
    severity: row.severity as Severity,
    version: row.version,
    serviceId: row.service_id,
    clientId: row.client_id,
    environment: row.environment,
    integrationId: row.integration_id,
    dedupKey: row.dedup_key,
    createdByType: row.created_by_type as 'user' | 'system' | 'alert',
    createdByUserId: row.created_by_user_id,
    commanderUserId: row.commander_user_id,
    assigneeUserId: row.assignee_user_id,
    acknowledgedAt: row.acknowledged_at,
    acknowledgedByUserId: row.acknowledged_by_user_id,
    mitigatedAt: row.mitigated_at,
    resolvedAt: row.resolved_at,
    reopenedAt: row.reopened_at,
    mergedIntoIncidentId: row.merged_into_incident_id,
    createdAt: row.created_at,
    updatedAt: row.updated_at,
  };
}

@Injectable()
export class IncidentsRepository {
  async nextNumber(client: PoolClient, orgId: string): Promise<number> {
    const result = await client.query<{ last_number: number }>(
      `insert into incident_counters (org_id, last_number)
       values ($1, 1)
       on conflict (org_id) do update set last_number = incident_counters.last_number + 1
       returning last_number`,
      [orgId],
    );
    return result.rows[0]?.last_number ?? 1;
  }

  async insertIncident(
    client: PoolClient,
    record: {
      id: string;
      orgId: string;
      number: number;
      title: string;
      description: string;
      status: IncidentStatus;
      severity: Severity;
      serviceId: string;
      clientId: string;
      environment: string;
      integrationId: string | null;
      dedupKey: string | null;
      createdByType: 'user' | 'system' | 'alert';
      createdByUserId: string | null;
      createdAt: Date;
    },
  ): Promise<IncidentRecord> {
    const result = await client.query<IncidentRow>(
      `insert into incidents
         (id, org_id, number, title, description, status, severity, version,
          service_id, client_id, environment, integration_id, dedup_key,
          created_by_type, created_by_user_id, created_at, updated_at)
       values ($1, $2, $3, $4, $5, $6, $7, 1, $8, $9, $10, $11, $12, $13, $14, $15, $15)
       returning ${incidentColumns}`,
      [
        record.id,
        record.orgId,
        record.number,
        record.title,
        record.description,
        record.status,
        record.severity,
        record.serviceId,
        record.clientId,
        record.environment,
        record.integrationId,
        record.dedupKey,
        record.createdByType,
        record.createdByUserId,
        record.createdAt,
      ],
    );
    return mapIncident(result.rows[0]!);
  }

  async findIncident(
    client: PoolClient,
    orgId: string,
    incidentId: string,
  ): Promise<IncidentRecord | null> {
    const result = await client.query<IncidentRow>(
      `select ${incidentColumns} from incidents where id = $1 and org_id = $2`,
      [incidentId, orgId],
    );
    return result.rows[0] === undefined ? null : mapIncident(result.rows[0]);
  }

  async lockIncident(
    client: PoolClient,
    orgId: string,
    incidentId: string,
  ): Promise<IncidentRecord | null> {
    const result = await client.query<IncidentRow>(
      `select ${incidentColumns} from incidents where id = $1 and org_id = $2 for update`,
      [incidentId, orgId],
    );
    return result.rows[0] === undefined ? null : mapIncident(result.rows[0]);
  }

  async lockIncidents(
    client: PoolClient,
    orgId: string,
    incidentIds: readonly string[],
  ): Promise<IncidentRecord[]> {
    const result = await client.query<IncidentRow>(
      `select ${incidentColumns} from incidents
        where org_id = $1 and id = any($2::uuid[])
        order by id asc
        for update`,
      [orgId, incidentIds],
    );
    return result.rows.map(mapIncident);
  }

  async findOpenByDedup(
    client: PoolClient,
    orgId: string,
    integrationId: string,
    dedupKey: string,
  ): Promise<IncidentRecord | null> {
    const result = await client.query<IncidentRow>(
      `select ${incidentColumns} from incidents
        where org_id = $1 and integration_id = $2 and dedup_key = $3
          and status <> 'resolved' and merged_into_incident_id is null
        limit 1`,
      [orgId, integrationId, dedupKey],
    );
    return result.rows[0] === undefined ? null : mapIncident(result.rows[0]);
  }

  async findRecentResolvedByDedup(
    client: PoolClient,
    orgId: string,
    integrationId: string,
    dedupKey: string,
    resolvedAfter: Date,
  ): Promise<IncidentRecord | null> {
    const result = await client.query<IncidentRow>(
      `select ${incidentColumns} from incidents
        where org_id = $1 and integration_id = $2 and dedup_key = $3
          and status = 'resolved' and merged_into_incident_id is null
          and resolved_at >= $4
        order by resolved_at desc
        limit 1`,
      [orgId, integrationId, dedupKey, resolvedAfter],
    );
    return result.rows[0] === undefined ? null : mapIncident(result.rows[0]);
  }

  async acknowledge(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    userId: string,
    now: Date,
  ): Promise<IncidentRecord> {
    const result = await client.query<IncidentRow>(
      `update incidents
          set acknowledged_at = $3,
              acknowledged_by_user_id = $4,
              status = case when status = 'triggered' then 'investigating' else status end,
              version = version + 1,
              updated_at = $3
        where id = $1 and org_id = $2
        returning ${incidentColumns}`,
      [incidentId, orgId, now, userId],
    );
    return mapIncident(result.rows[0]!);
  }

  async assign(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    assigneeUserId: string,
    now: Date,
  ): Promise<IncidentRecord> {
    const result = await client.query<IncidentRow>(
      `update incidents
          set assignee_user_id = $3, version = version + 1, updated_at = $4
        where id = $1 and org_id = $2
        returning ${incidentColumns}`,
      [incidentId, orgId, assigneeUserId, now],
    );
    return mapIncident(result.rows[0]!);
  }

  async changeSeverity(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    severity: Severity,
    now: Date,
  ): Promise<IncidentRecord> {
    const result = await client.query<IncidentRow>(
      `update incidents
          set severity = $3, version = version + 1, updated_at = $4
        where id = $1 and org_id = $2
        returning ${incidentColumns}`,
      [incidentId, orgId, severity, now],
    );
    return mapIncident(result.rows[0]!);
  }

  async resolve(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    now: Date,
  ): Promise<IncidentRecord> {
    const result = await client.query<IncidentRow>(
      `update incidents
          set status = 'resolved',
              resolved_at = coalesce(resolved_at, $3),
              version = version + 1,
              updated_at = $3
        where id = $1 and org_id = $2
        returning ${incidentColumns}`,
      [incidentId, orgId, now],
    );
    return mapIncident(result.rows[0]!);
  }

  async reopen(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    now: Date,
  ): Promise<IncidentRecord> {
    const result = await client.query<IncidentRow>(
      `update incidents
          set status = 'triggered',
              acknowledged_at = null,
              acknowledged_by_user_id = null,
              resolved_at = null,
              reopened_at = $3,
              version = version + 1,
              updated_at = $3
        where id = $1 and org_id = $2
        returning ${incidentColumns}`,
      [incidentId, orgId, now],
    );
    return mapIncident(result.rows[0]!);
  }

  async touchVersion(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    now: Date,
  ): Promise<IncidentRecord> {
    const result = await client.query<IncidentRow>(
      `update incidents set version = version + 1, updated_at = $3
        where id = $1 and org_id = $2
        returning ${incidentColumns}`,
      [incidentId, orgId, now],
    );
    return mapIncident(result.rows[0]!);
  }

  async markMerged(
    client: PoolClient,
    orgId: string,
    duplicateId: string,
    survivingId: string,
    now: Date,
  ): Promise<IncidentRecord> {
    const result = await client.query<IncidentRow>(
      `update incidents
          set merged_into_incident_id = $3,
              status = 'resolved',
              resolved_at = coalesce(resolved_at, $4),
              version = version + 1,
              updated_at = $4
        where id = $1 and org_id = $2
        returning ${incidentColumns}`,
      [duplicateId, orgId, survivingId, now],
    );
    return mapIncident(result.rows[0]!);
  }

  async nextTimelineSeq(client: PoolClient, incidentId: string): Promise<number> {
    const result = await client.query<{ next_seq: number }>(
      `select coalesce(max(seq), 0) + 1 as next_seq from incident_timeline_events where incident_id = $1`,
      [incidentId],
    );
    return result.rows[0]?.next_seq ?? 1;
  }

  async insertTimeline(
    client: PoolClient,
    record: {
      id: string;
      orgId: string;
      incidentId: string;
      seq: number;
      type: TimelineEventType;
      actorType: 'user' | 'system' | 'provider';
      actorUserId: string | null;
      note: string | null;
      fromStatus: IncidentStatus | null;
      toStatus: IncidentStatus | null;
      fromSeverity: Severity | null;
      toSeverity: Severity | null;
      targetUserId: string | null;
      referenceEventId: string | null;
      mergedIncidentId: string | null;
      createdAt: Date;
    },
  ): Promise<TimelineEventRecord> {
    const result = await client.query<TimelineRow>(
      `insert into incident_timeline_events
         (id, org_id, incident_id, seq, type, actor_type, actor_user_id, note,
          from_status, to_status, from_severity, to_severity, target_user_id,
          reference_event_id, merged_incident_id, created_at)
       values ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14,$15,$16)
       returning id, incident_id, seq, type, actor_type, actor_user_id, note,
                 from_status, to_status, from_severity, to_severity,
                 target_user_id, reference_event_id, merged_incident_id, created_at`,
      [
        record.id,
        record.orgId,
        record.incidentId,
        record.seq,
        record.type,
        record.actorType,
        record.actorUserId,
        record.note,
        record.fromStatus,
        record.toStatus,
        record.fromSeverity,
        record.toSeverity,
        record.targetUserId,
        record.referenceEventId,
        record.mergedIncidentId,
        record.createdAt,
      ],
    );
    return mapTimeline(result.rows[0]!);
  }

  async listTimeline(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    cursorSeq: number | null,
    limit: number,
  ): Promise<TimelineEventRecord[]> {
    const result = await client.query<TimelineRow>(
      `select id, incident_id, seq, type, actor_type, actor_user_id, note,
              from_status, to_status, from_severity, to_severity,
              target_user_id, reference_event_id, merged_incident_id, created_at
         from incident_timeline_events
        where org_id = $1 and incident_id = $2
          and ($3::int is null or seq < $3)
        order by seq desc
        limit $4`,
      [orgId, incidentId, cursorSeq, limit],
    );
    return result.rows.map(mapTimeline);
  }

  async upsertResponder(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    userId: string,
    role: ResponderRole,
    now: Date,
  ): Promise<void> {
    await client.query(
      `insert into incident_responders (id, org_id, incident_id, user_id, role, joined_at)
       values (gen_random_uuid(), $1, $2, $3, $4, $5)
       on conflict (incident_id, user_id) do update set role = excluded.role`,
      [orgId, incidentId, userId, role, now],
    );
  }

  async listResponders(
    client: PoolClient,
    orgId: string,
    incidentId: string,
  ): Promise<ResponderRecord[]> {
    const result = await client.query<{ user_id: string; role: string; joined_at: Date }>(
      `select user_id, role, joined_at from incident_responders
        where org_id = $1 and incident_id = $2 order by joined_at asc`,
      [orgId, incidentId],
    );
    return result.rows.map((row) => ({
      userId: row.user_id,
      role: row.role as ResponderRole,
      joinedAt: row.joined_at,
    }));
  }

  async listIncidents(
    client: PoolClient,
    orgId: string,
    filters: {
      statuses: readonly IncidentStatus[];
      severities: readonly Severity[];
      serviceId: string | null;
      clientId: string | null;
      q: string | null;
      qServiceIds: readonly string[];
      cursorCreatedAt: Date | null;
      cursorId: string | null;
      limit: number;
    },
  ): Promise<IncidentRecord[]> {
    const conditions = ['org_id = $1'];
    const parameters: unknown[] = [orgId];
    if (filters.statuses.length > 0) {
      parameters.push(filters.statuses);
      conditions.push(`status = any($${parameters.length}::text[])`);
    }
    if (filters.severities.length > 0) {
      parameters.push(filters.severities);
      conditions.push(`severity = any($${parameters.length}::text[])`);
    }
    if (filters.serviceId !== null) {
      parameters.push(filters.serviceId);
      conditions.push(`service_id = $${parameters.length}`);
    }
    if (filters.clientId !== null) {
      parameters.push(filters.clientId);
      conditions.push(`client_id = $${parameters.length}`);
    }
    if (filters.q !== null && filters.q.trim().length > 0) {
      parameters.push(`%${filters.q.trim()}%`);
      const p = parameters.length;
      let qCondition = `(title ilike $${p} or number::text ilike $${p})`;
      if (filters.qServiceIds.length > 0) {
        parameters.push(filters.qServiceIds);
        qCondition = `(${qCondition} or service_id = any($${parameters.length}::uuid[]))`;
      }
      conditions.push(qCondition);
    }
    if (filters.cursorCreatedAt !== null && filters.cursorId !== null) {
      parameters.push(filters.cursorCreatedAt, filters.cursorId);
      const n = parameters.length;
      conditions.push(`(created_at, id) < ($${n - 1}, $${n}::uuid)`);
    }
    parameters.push(filters.limit);
    const result = await client.query<IncidentRow>(
      `select ${incidentColumns} from incidents
        where ${conditions.join(' and ')}
        order by created_at desc, id desc
        limit $${parameters.length}`,
      parameters,
    );
    return result.rows.map(mapIncident);
  }

  async listOpenForService(
    client: PoolClient,
    orgId: string,
    serviceId: string,
    limit: number,
  ): Promise<IncidentRecord[]> {
    const result = await client.query<IncidentRow>(
      `select ${incidentColumns} from incidents
        where org_id = $1 and service_id = $2 and status <> 'resolved'
        order by created_at desc limit $3`,
      [orgId, serviceId, limit],
    );
    return result.rows.map(mapIncident);
  }

  async listOpenForServices(
    client: PoolClient,
    orgId: string,
    serviceIds: readonly string[],
  ): Promise<IncidentRecord[]> {
    if (serviceIds.length === 0) {
      return [];
    }
    const result = await client.query<IncidentRow>(
      `select ${incidentColumns} from incidents
        where org_id = $1 and status <> 'resolved' and service_id = any($2::uuid[])
        order by created_at desc`,
      [orgId, serviceIds],
    );
    return result.rows.map(mapIncident);
  }

  async listOpenServiceIds(client: PoolClient, orgId: string): Promise<string[]> {
    const result = await client.query<{ service_id: string }>(
      `select distinct service_id from incidents where org_id = $1 and status <> 'resolved'`,
      [orgId],
    );
    return result.rows.map((row) => row.service_id);
  }

  async listForClientPeriod(
    client: PoolClient,
    orgId: string,
    clientId: string,
    from: Date,
    to: Date,
  ): Promise<IncidentRecord[]> {
    const result = await client.query<IncidentRow>(
      `select ${incidentColumns} from incidents
        where org_id = $1 and client_id = $2 and created_at >= $3 and created_at < $4`,
      [orgId, clientId, from, to],
    );
    return result.rows.map(mapIncident);
  }

  async countsByMonth(
    client: PoolClient,
    orgId: string,
    clientId: string,
    from: Date,
  ): Promise<{ month: string; count: number }[]> {
    const result = await client.query<{ month: string; count: number }>(
      `select to_char(date_trunc('month', created_at), 'YYYY-MM') as month,
              count(*)::int as count
         from incidents
        where org_id = $1 and client_id = $2 and created_at >= $3
        group by 1 order by 1`,
      [orgId, clientId, from],
    );
    return result.rows;
  }
}

function mapTimeline(row: TimelineRow): TimelineEventRecord {
  return {
    id: row.id,
    incidentId: row.incident_id,
    seq: row.seq,
    type: row.type as TimelineEventType,
    actorType: row.actor_type as 'user' | 'system' | 'provider',
    actorUserId: row.actor_user_id,
    note: row.note,
    fromStatus: row.from_status as IncidentStatus | null,
    toStatus: row.to_status as IncidentStatus | null,
    fromSeverity: row.from_severity as Severity | null,
    toSeverity: row.to_severity as Severity | null,
    targetUserId: row.target_user_id,
    referenceEventId: row.reference_event_id,
    mergedIncidentId: row.merged_incident_id,
    createdAt: row.created_at,
  };
}
