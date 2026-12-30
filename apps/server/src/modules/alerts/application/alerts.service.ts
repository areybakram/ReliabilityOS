import { BadRequestException, Inject, Injectable, NotFoundException } from '@nestjs/common';
import { v7 as uuidv7 } from 'uuid';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { APP_CONFIG, type AppConfig } from '../../../platform/config/config';
import { DatabaseService } from '../../../platform/database/database.service';
import type { NormalizedAlert } from '../../../platform/domain/normalized-alert';
import type { AuthContext } from '../../../platform/security/auth-context';
import { CatalogService } from '../../catalog/application/catalog.service';
import { IncidentsService } from '../../incidents/application/incidents.service';
import { TenancyService } from '../../tenancy/application/tenancy.service';
import type { AlertRecord } from '../domain/alert';
import { AlertsRepository } from '../infrastructure/alerts.repository';
import * as dto from '../interface/alerts.dto';

interface ProcessInput {
  readonly orgId: string;
  readonly integrationId: string;
  readonly defaultServiceId: string | null;
  readonly alerts: readonly NormalizedAlert[];
  readonly isTest: boolean;
  readonly receivedAt: Date;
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

@Injectable()
export class AlertsService {
  constructor(
    @Inject(APP_CLOCK) private readonly clock: Clock,
    @Inject(APP_CONFIG) private readonly config: AppConfig,
    private readonly database: DatabaseService,
    private readonly catalog: CatalogService,
    private readonly incidents: IncidentsService,
    private readonly tenancy: TenancyService,
    private readonly repository: AlertsRepository,
  ) {}

  async processAlerts(input: ProcessInput): Promise<void> {
    for (const normalized of input.alerts) {
      await this.processAlert(input, normalized);
    }
  }

  private async processAlert(input: ProcessInput, normalized: NormalizedAlert): Promise<void> {
    const service =
      (normalized.serviceKey === null
        ? null
        : await this.catalog.findServiceByName(input.orgId, normalized.serviceKey)) ??
      (input.defaultServiceId === null
        ? null
        : await this.catalog.getServiceInternal(input.orgId, input.defaultServiceId));
    const serviceId = service !== null && service.archivedAt === null ? service.id : null;
    const providerAt = normalized.endedAt ?? normalized.startedAt ?? input.receivedAt;
    const windowMinutes = this.config.alerts.flappingWindowMinutes * 60_000;

    const processed = await this.database.withOrgContext(input.orgId, null, async (client) => {
      const existing = await this.repository.lockAlert(
        client,
        input.orgId,
        input.integrationId,
        normalized.dedupKey,
      );
      if (existing === null) {
        const id = uuidv7();
        const record = await this.repository.insertAlert(client, {
          id,
          orgId: input.orgId,
          integrationId: input.integrationId,
          serviceId,
          dedupKey: normalized.dedupKey,
          provider: normalized.provider,
          externalId: normalized.externalId,
          status: normalized.status,
          title: normalized.title,
          description: normalized.description,
          severity: normalized.severity,
          serviceKey: normalized.serviceKey,
          environment: normalized.environment,
          labels: normalized.labels,
          sourceUrl: normalized.sourceUrl,
          startedAt: normalized.startedAt,
          endedAt: normalized.endedAt,
          lastProviderAt: providerAt,
          transitionWindowStartedAt: input.receivedAt,
          transitionCount: 1,
          isTest: input.isTest,
          now: input.receivedAt,
        });
        await this.repository.insertOccurrence(client, input.orgId, id, input.receivedAt);
        return { record, transitionOccurred: true };
      }

      if (
        existing.lastProviderAt !== null &&
        providerAt.getTime() < existing.lastProviderAt.getTime()
      ) {
        await this.repository.recordDuplicateOccurrence(
          client,
          input.orgId,
          existing.id,
          input.receivedAt,
        );
        return { record: existing, transitionOccurred: false };
      }

      const statusChanged = existing.status !== normalized.status;
      let transitionCount = existing.transitionCount;
      let windowStart = existing.transitionWindowStartedAt ?? input.receivedAt;
      let flapping = existing.flapping;
      if (statusChanged) {
        if (input.receivedAt.getTime() - windowStart.getTime() <= windowMinutes) {
          transitionCount += 1;
        } else {
          transitionCount = 1;
          windowStart = input.receivedAt;
        }
        flapping = transitionCount > this.config.alerts.flappingTransitions;
      }
      const updated = await this.repository.updateAlert(client, {
        orgId: input.orgId,
        alertId: existing.id,
        serviceId: serviceId ?? existing.serviceId,
        status: normalized.status,
        title: normalized.title,
        description: normalized.description,
        severity: normalized.severity,
        labels: normalized.labels,
        environment: normalized.environment ?? existing.environment,
        sourceUrl: normalized.sourceUrl ?? existing.sourceUrl,
        startedAt: normalized.startedAt ?? existing.startedAt,
        endedAt: normalized.endedAt ?? existing.endedAt,
        lastProviderAt: providerAt,
        resolvedAt:
          normalized.status === 'resolved' ? (normalized.endedAt ?? input.receivedAt) : null,
        transitionWindowStartedAt: windowStart,
        transitionCount,
        flapping,
        now: input.receivedAt,
      });
      await this.repository.insertOccurrence(client, input.orgId, existing.id, input.receivedAt);
      return { record: updated, transitionOccurred: statusChanged };
    });

    if (input.isTest) {
      return;
    }
    const alert = processed.record;
    if (alert.serviceId === null) {
      return;
    }

    if (alert.status === 'firing') {
      const result = await this.incidents.onAlertFiring({
        orgId: input.orgId,
        integrationId: input.integrationId,
        dedupKey: alert.dedupKey,
        serviceId: alert.serviceId,
        title: alert.title,
        description: alert.description,
        severity: alert.severity,
        alertId: alert.id,
      });
      const linked = await this.database.withOrgContext(input.orgId, null, (client) =>
        this.repository.linkIncident(
          client,
          input.orgId,
          result.incidentId,
          alert.id,
          input.receivedAt,
        ),
      );
      if (linked) {
        await this.incidents.recordAlertLinked(input.orgId, result.incidentId);
      }
      return;
    }

    const incidentIds = await this.database.withOrgContext(input.orgId, null, (client) =>
      this.repository.linkedIncidentIds(client, input.orgId, alert.id),
    );
    for (const incidentId of incidentIds) {
      const allResolved = await this.database.withOrgContext(input.orgId, null, (client) =>
        this.repository.allLinkedAlertsResolved(client, input.orgId, incidentId),
      );
      await this.incidents.handleAlertResolution(input.orgId, incidentId, allResolved);
    }
  }

  async listIncidentAlerts(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    query: dto.AlertListQueryDto,
  ): Promise<dto.AlertPageDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'incident.view');
    await this.incidents.ensureIncidentExists(orgId, incidentId);
    const limit = query.limit ?? 30;
    let cursor: { linkedAt: Date; alertId: string } | null = null;
    if (query.cursor !== undefined && query.cursor.length > 0) {
      const decoded = decodeCursor(query.cursor);
      const linkedAt = new Date(decoded.linkedAt ?? '');
      const alertId = decoded.alertId ?? '';
      if (Number.isNaN(linkedAt.getTime()) || alertId.length === 0) {
        throw new BadRequestException({ code: 'invalid_cursor', message: 'Invalid cursor' });
      }
      cursor = { linkedAt, alertId };
    }
    const rows = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.listIncidentAlerts(client, orgId, incidentId, cursor, limit + 1),
    );
    const hasMore = rows.length > limit;
    const page = rows.slice(0, limit);
    const last = page[page.length - 1];
    return {
      serverNow: this.clock.now(),
      items: page.map((row) => this.toLinkedDto(row.alert)),
      hasMore,
      nextCursor:
        hasMore && last !== undefined
          ? encodeCursor({
              linkedAt: last.linkedAt.toISOString(),
              alertId: last.alert.id,
            })
          : null,
    };
  }

  async getIncidentAlert(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    alertId: string,
  ): Promise<dto.AlertDetailDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'incident.view');
    await this.incidents.ensureIncidentExists(orgId, incidentId);
    const alert = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.getIncidentAlert(client, orgId, incidentId, alertId),
    );
    if (alert === null) {
      throw new NotFoundException({ code: 'alert_not_found', message: 'Alert not found' });
    }
    const now = this.clock.now();
    const from = new Date(now.getTime() - 24 * 3600 * 1000);
    const points = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.alertSeries(client, orgId, alertId, from, now, 300),
    );
    return {
      ...this.toLinkedDto(alert),
      externalId: alert.externalId,
      description: alert.description,
      serviceKey: alert.serviceKey,
      environment: alert.environment,
      labels: alert.labels,
      sourceUrl: alert.sourceUrl,
      startedAt: alert.startedAt,
      endedAt: alert.endedAt,
      occurrences: this.toSeries(from, now, 300, points),
    };
  }

  async getIncidentAlertSeries(
    auth: AuthContext,
    orgId: string,
    incidentId: string,
    query: dto.AlertSeriesQueryDto,
  ): Promise<dto.TimeSeriesDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'incident.view');
    await this.incidents.ensureIncidentExists(orgId, incidentId);
    const now = this.clock.now();
    const from = this.parseDateOr(query.from, new Date(now.getTime() - 24 * 3600 * 1000));
    const to = this.parseDateOr(query.to, now);
    if (from.getTime() > to.getTime()) {
      throw new BadRequestException({ code: 'invalid_range', message: 'from must be before to' });
    }
    const interval = 300;
    const points = await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.incidentAlertSeries(client, orgId, incidentId, from, to, interval),
    );
    return this.toSeries(from, to, interval, points);
  }

  private parseDateOr(value: string | undefined, fallback: Date): Date {
    if (value === undefined || value.trim() === '') {
      return fallback;
    }
    const parsed = new Date(value);
    if (Number.isNaN(parsed.getTime())) {
      throw new BadRequestException({ code: 'invalid_date', message: 'Invalid date' });
    }
    return parsed;
  }

  private toLinkedDto(alert: AlertRecord): dto.LinkedAlertDto {
    return {
      id: alert.id,
      provider: alert.provider,
      title: alert.title,
      status: alert.status,
      severity: alert.severity,
      count: alert.count,
      firstAt: alert.firstSeenAt,
      lastAt: alert.lastSeenAt,
    };
  }

  private toSeries(
    from: Date,
    to: Date,
    intervalSeconds: number,
    rows: readonly { bucket: Date; count: number }[],
  ): dto.TimeSeriesDto {
    return {
      from,
      to,
      intervalSeconds,
      total: rows.reduce((sum, row) => sum + row.count, 0),
      points: rows.map((row) => ({ at: row.bucket, count: row.count })),
    };
  }
}
