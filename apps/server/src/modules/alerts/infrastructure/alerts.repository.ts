import { Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';

import type { Severity } from '../../../platform/domain/severity';
import type { AlertRecord, AlertStatus } from '../domain/alert';

interface AlertRow {
  id: string;
  integration_id: string;
  service_id: string | null;
  dedup_key: string;
  provider: string;
  external_id: string | null;
  status: string;
  title: string;
  description: string;
  severity: string;
  service_key: string | null;
  environment: string | null;
  labels: Record<string, string>;
  source_url: string | null;
  started_at: Date | null;
  ended_at: Date | null;
  first_seen_at: Date;
  last_seen_at: Date;
  resolved_at: Date | null;
  last_provider_at: Date | null;
  count: number;
  transition_window_started_at: Date | null;
  transition_count: number;
  flapping: boolean;
  is_test: boolean;
}

const alertColumns = `id, integration_id, service_id, dedup_key, provider, external_id,
  status, title, description, severity, service_key, environment, labels, source_url,
  started_at, ended_at, first_seen_at, last_seen_at, resolved_at, last_provider_at,
  count, transition_window_started_at, transition_count, flapping, is_test`;

function mapAlert(row: AlertRow): AlertRecord {
  return {
    id: row.id,
    integrationId: row.integration_id,
    serviceId: row.service_id,
    dedupKey: row.dedup_key,
    provider: row.provider,
    externalId: row.external_id,
    status: row.status as AlertStatus,
    title: row.title,
    description: row.description,
    severity: row.severity as Severity,
    serviceKey: row.service_key,
    environment: row.environment,
    labels: row.labels,
    sourceUrl: row.source_url,
    startedAt: row.started_at,
    endedAt: row.ended_at,
    firstSeenAt: row.first_seen_at,
    lastSeenAt: row.last_seen_at,
    resolvedAt: row.resolved_at,
    lastProviderAt: row.last_provider_at,
    count: row.count,
    transitionWindowStartedAt: row.transition_window_started_at,
    transitionCount: row.transition_count,
    flapping: row.flapping,
    isTest: row.is_test,
  };
}

export interface AlertInsertRecord {
  readonly id: string;
  readonly orgId: string;
  readonly integrationId: string;
  readonly serviceId: string | null;
  readonly dedupKey: string;
  readonly provider: string;
  readonly externalId: string | null;
  readonly status: AlertStatus;
  readonly title: string;
  readonly description: string;
  readonly severity: Severity;
  readonly serviceKey: string | null;
  readonly environment: string | null;
  readonly labels: Record<string, string>;
  readonly sourceUrl: string | null;
  readonly startedAt: Date | null;
  readonly endedAt: Date | null;
  readonly lastProviderAt: Date | null;
  readonly transitionWindowStartedAt: Date;
  readonly transitionCount: number;
  readonly isTest: boolean;
  readonly now: Date;
}

@Injectable()
export class AlertsRepository {
  async lockAlert(
    client: PoolClient,
    orgId: string,
    integrationId: string,
    dedupKey: string,
  ): Promise<AlertRecord | null> {
    const result = await client.query<AlertRow>(
      `select ${alertColumns} from alerts
        where org_id = $1 and integration_id = $2 and dedup_key = $3
        for update`,
      [orgId, integrationId, dedupKey],
    );
    return result.rows[0] === undefined ? null : mapAlert(result.rows[0]);
  }

  async insertAlert(client: PoolClient, record: AlertInsertRecord): Promise<AlertRecord> {
    const result = await client.query<AlertRow>(
      `insert into alerts
         (id, org_id, integration_id, service_id, dedup_key, provider, external_id,
          status, title, description, severity, service_key, environment, labels,
          source_url, started_at, ended_at, first_seen_at, last_seen_at, resolved_at,
          last_provider_at, count, transition_window_started_at, transition_count,
          flapping, is_test, created_at, updated_at)
       values ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14::jsonb,$15,$16,$17,$18,$18,$19,$20,1,$21,$22,false,$23,$18,$18)
       returning ${alertColumns}`,
      [
        record.id,
        record.orgId,
        record.integrationId,
        record.serviceId,
        record.dedupKey,
        record.provider,
        record.externalId,
        record.status,
        record.title,
        record.description,
        record.severity,
        record.serviceKey,
        record.environment,
        JSON.stringify(record.labels),
        record.sourceUrl,
        record.startedAt,
        record.endedAt,
        record.now,
        record.status === 'resolved' ? record.now : null,
        record.lastProviderAt,
        record.transitionWindowStartedAt,
        record.transitionCount,
        record.isTest,
      ],
    );
    return mapAlert(result.rows[0]!);
  }

  async updateAlert(
    client: PoolClient,
    input: {
      orgId: string;
      alertId: string;
      serviceId: string | null;
      status: AlertStatus;
      title: string;
      description: string;
      severity: Severity;
      labels: Record<string, string>;
      environment: string | null;
      sourceUrl: string | null;
      startedAt: Date | null;
      endedAt: Date | null;
      lastProviderAt: Date | null;
      resolvedAt: Date | null;
      transitionWindowStartedAt: Date;
      transitionCount: number;
      flapping: boolean;
      now: Date;
    },
  ): Promise<AlertRecord> {
    const result = await client.query<AlertRow>(
      `update alerts
          set service_id = $3, status = $4, title = $5, description = $6, severity = $7,
              labels = $8::jsonb, environment = $9, source_url = $10, started_at = $11,
              ended_at = $12, last_provider_at = $13, resolved_at = $14,
              transition_window_started_at = $15, transition_count = $16, flapping = $17,
              count = count + 1, last_seen_at = $18, updated_at = $18
        where id = $1 and org_id = $2
        returning ${alertColumns}`,
      [
        input.alertId,
        input.orgId,
        input.serviceId,
        input.status,
        input.title,
        input.description,
        input.severity,
        JSON.stringify(input.labels),
        input.environment,
        input.sourceUrl,
        input.startedAt,
        input.endedAt,
        input.lastProviderAt,
        input.resolvedAt,
        input.transitionWindowStartedAt,
        input.transitionCount,
        input.flapping,
        input.now,
      ],
    );
    return mapAlert(result.rows[0]!);
  }

  async recordDuplicateOccurrence(
    client: PoolClient,
    orgId: string,
    alertId: string,
    occurredAt: Date,
  ): Promise<void> {
    await client.query(
      `update alerts set count = count + 1, last_seen_at = $3, updated_at = $3
        where id = $1 and org_id = $2`,
      [alertId, orgId, occurredAt],
    );
    await this.insertOccurrence(client, orgId, alertId, occurredAt);
  }

  async insertOccurrence(
    client: PoolClient,
    orgId: string,
    alertId: string,
    occurredAt: Date,
    count = 1,
  ): Promise<void> {
    await client.query(
      `insert into alert_occurrences (id, org_id, alert_id, occurred_at, count)
       values (gen_random_uuid(), $1, $2, $3, $4)`,
      [orgId, alertId, occurredAt, count],
    );
  }

  async linkIncident(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    alertId: string,
    now: Date,
  ): Promise<boolean> {
    const result = await client.query(
      `insert into incident_alerts (id, org_id, incident_id, alert_id, linked_at)
       values (gen_random_uuid(), $1, $2, $3, $4)
       on conflict (incident_id, alert_id) do nothing
       returning id`,
      [orgId, incidentId, alertId, now],
    );
    return result.rowCount === 1;
  }

  async linkedIncidentIds(client: PoolClient, orgId: string, alertId: string): Promise<string[]> {
    const result = await client.query<{ incident_id: string }>(
      `select incident_id from incident_alerts where org_id = $1 and alert_id = $2`,
      [orgId, alertId],
    );
    return result.rows.map((row) => row.incident_id);
  }

  async allLinkedAlertsResolved(
    client: PoolClient,
    orgId: string,
    incidentId: string,
  ): Promise<boolean> {
    const result = await client.query<{ total: number; open: number }>(
      `select count(*)::int as total,
              count(*) filter (where a.status <> 'resolved')::int as open
         from incident_alerts ia
         join alerts a on a.id = ia.alert_id and a.org_id = ia.org_id
        where ia.org_id = $1 and ia.incident_id = $2`,
      [orgId, incidentId],
    );
    const row = result.rows[0];
    return row !== undefined && row.total > 0 && row.open === 0;
  }

  async listIncidentAlerts(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    cursor: { linkedAt: Date; alertId: string } | null,
    limit: number,
  ): Promise<{ alert: AlertRecord; linkedAt: Date }[]> {
    const params: unknown[] = [orgId, incidentId];
    let cursorSql = '';
    if (cursor !== null) {
      params.push(cursor.linkedAt, cursor.alertId);
      cursorSql = `and (ia.linked_at, ia.alert_id) < ($3, $4::uuid)`;
    }
    params.push(limit);
    const result = await client.query<AlertRow & { linked_at: Date }>(
      `select ${alertColumns
        .split(', ')
        .map((col) => `a.${col}`)
        .join(', ')}, ia.linked_at
         from incident_alerts ia
         join alerts a on a.id = ia.alert_id and a.org_id = ia.org_id
        where ia.org_id = $1 and ia.incident_id = $2 ${cursorSql}
        order by ia.linked_at desc, ia.alert_id desc
        limit $${params.length}`,
      params,
    );
    return result.rows.map((row) => ({ alert: mapAlert(row), linkedAt: row.linked_at }));
  }

  async getIncidentAlert(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    alertId: string,
  ): Promise<AlertRecord | null> {
    const result = await client.query<AlertRow>(
      `select ${alertColumns
        .split(', ')
        .map((col) => `a.${col}`)
        .join(', ')}
         from incident_alerts ia
         join alerts a on a.id = ia.alert_id and a.org_id = ia.org_id
        where ia.org_id = $1 and ia.incident_id = $2 and ia.alert_id = $3`,
      [orgId, incidentId, alertId],
    );
    return result.rows[0] === undefined ? null : mapAlert(result.rows[0]);
  }

  async alertSeries(
    client: PoolClient,
    orgId: string,
    alertId: string,
    from: Date,
    to: Date,
    intervalSeconds: number,
  ): Promise<{ bucket: Date; count: number }[]> {
    const result = await client.query<{ bucket: Date; count: number }>(
      `select to_timestamp(floor(extract(epoch from occurred_at) / $4) * $4) as bucket,
              sum(count)::int as count
         from alert_occurrences
        where org_id = $1 and alert_id = $2 and occurred_at >= $3 and occurred_at <= $5
        group by 1 order by 1`,
      [orgId, alertId, from, intervalSeconds, to],
    );
    return result.rows;
  }

  async incidentAlertSeries(
    client: PoolClient,
    orgId: string,
    incidentId: string,
    from: Date,
    to: Date,
    intervalSeconds: number,
  ): Promise<{ bucket: Date; count: number }[]> {
    const result = await client.query<{ bucket: Date; count: number }>(
      `select to_timestamp(floor(extract(epoch from o.occurred_at) / $4) * $4) as bucket,
              sum(o.count)::int as count
         from incident_alerts ia
         join alert_occurrences o on o.alert_id = ia.alert_id and o.org_id = ia.org_id
        where ia.org_id = $1 and ia.incident_id = $2
          and o.occurred_at >= $3 and o.occurred_at <= $5
        group by 1 order by 1`,
      [orgId, incidentId, from, intervalSeconds, to],
    );
    return result.rows;
  }
}
