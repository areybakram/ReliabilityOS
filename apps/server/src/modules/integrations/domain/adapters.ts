import { createHash } from 'node:crypto';

import { type NormalizedAlert, WebhookParseError } from '../../../platform/domain/normalized-alert';
import type { Severity } from '../../../platform/domain/severity';

export type IntegrationType = 'generic' | 'alertmanager' | 'uptime_kuma';

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === 'object' && value !== null && !Array.isArray(value);
}

function readString(value: unknown): string | null {
  return typeof value === 'string' && value.length > 0 ? value : null;
}

function parseDate(value: unknown): Date | null {
  if (typeof value !== 'string' || value.trim() === '') {
    return null;
  }
  const parsed = new Date(value);
  return Number.isNaN(parsed.getTime()) ? null : parsed;
}

function parseTimestamp(value: unknown): Date | null {
  if (typeof value === 'number' && Number.isFinite(value)) {
    return new Date(value < 1_000_000_000_000 ? value * 1000 : value);
  }
  return parseDate(value);
}

function readLabels(value: unknown): Record<string, string> {
  if (!isRecord(value)) {
    return {};
  }
  const labels: Record<string, string> = {};
  for (const [key, raw] of Object.entries(value)) {
    if (typeof raw === 'string' || typeof raw === 'number' || typeof raw === 'boolean') {
      labels[key] = String(raw);
    }
  }
  return labels;
}

function shortHash(value: unknown): string {
  return createHash('sha256').update(JSON.stringify(value), 'utf8').digest('hex').slice(0, 24);
}

function altermanagerSeverity(labels: Record<string, string>): Severity {
  const raw = (labels.severity ?? labels.priority ?? labels.level ?? '').toLowerCase();
  if (raw === 'critical' || raw === 'fatal' || raw === 'sev1' || raw === 'p1') {
    return 'SEV1';
  }
  if (raw === 'error' || raw === 'high' || raw === 'sev2' || raw === 'p2') {
    return 'SEV2';
  }
  if (raw === 'warning' || raw === 'medium' || raw === 'sev3' || raw === 'p3') {
    return 'SEV3';
  }
  return 'SEV4';
}

function parseStatus(value: unknown): 'firing' | 'resolved' {
  if (value === 'firing' || value === 'resolved') {
    return value;
  }
  throw new WebhookParseError('Unsupported alert status');
}

function parseSeverity(value: unknown, fallback: Severity): Severity {
  if (value === 'SEV1' || value === 'SEV2' || value === 'SEV3' || value === 'SEV4') {
    return value;
  }
  return fallback;
}

export function parseGenericWebhook(payload: unknown, receivedAt: Date): NormalizedAlert[] {
  if (!isRecord(payload)) {
    throw new WebhookParseError('Generic webhook body must be a JSON object');
  }
  const alertsRaw = payload.alerts;
  const items = Array.isArray(alertsRaw) ? alertsRaw : [payload];
  if (items.length === 0) {
    throw new WebhookParseError('Generic webhook contained no alerts');
  }
  return items.map((item) => {
    if (!isRecord(item)) {
      throw new WebhookParseError('Alert item must be an object');
    }
    const title = readString(item.title);
    if (title === null) {
      throw new WebhookParseError('Alert title is required');
    }
    const status = parseStatus(item.status);
    const labels = readLabels(item.labels);
    const startedAt = parseDate(item.startedAt) ?? (status === 'firing' ? receivedAt : null);
    const endedAt = parseDate(item.endedAt) ?? (status === 'resolved' ? receivedAt : null);
    const externalId = readString(item.externalId);
    const serviceKey = readString(item.serviceKey);
    return {
      provider: 'generic',
      externalId,
      dedupKey:
        externalId ??
        `generic:${shortHash({ title, serviceKey, startedAt: startedAt?.toISOString() ?? null })}`,
      status,
      title,
      description: readString(item.description) ?? '',
      severity: parseSeverity(item.severity, 'SEV3'),
      serviceKey,
      environment: readString(item.environment),
      labels,
      startedAt,
      endedAt,
      sourceUrl: readString(item.sourceUrl),
    };
  });
}

export function parseAlertmanagerWebhook(payload: unknown, receivedAt: Date): NormalizedAlert[] {
  if (!isRecord(payload) || !Array.isArray(payload.alerts) || payload.alerts.length === 0) {
    throw new WebhookParseError('Alertmanager payload must include alerts');
  }
  return payload.alerts.map((item) => {
    if (!isRecord(item)) {
      throw new WebhookParseError('Alertmanager alert must be an object');
    }
    const labels = readLabels(item.labels);
    const annotations = isRecord(item.annotations) ? item.annotations : {};
    const status = parseStatus(item.status);
    const title = readString(annotations.summary) ?? labels.alertname ?? 'Alertmanager alert';
    const fingerprint = readString(item.fingerprint);
    const dedupKey =
      fingerprint ?? `alertmanager:${shortHash({ alertname: labels.alertname ?? title, labels })}`;
    const startedAt = parseDate(item.startsAt) ?? (status === 'firing' ? receivedAt : null);
    const endedAt = parseDate(item.endsAt) ?? (status === 'resolved' ? receivedAt : null);
    return {
      provider: 'prometheus_alertmanager',
      externalId: fingerprint,
      dedupKey,
      status,
      title,
      description: readString(annotations.description) ?? '',
      severity: altermanagerSeverity(labels),
      serviceKey: readString(labels.service) ?? readString(labels.service_name),
      environment: readString(labels.environment) ?? readString(labels.env),
      labels,
      startedAt,
      endedAt,
      sourceUrl: readString(item.generatorURL) ?? readString(annotations.runbook_url),
    };
  });
}

export function parseUptimeKumaWebhook(payload: unknown, receivedAt: Date): NormalizedAlert[] {
  if (!isRecord(payload)) {
    throw new WebhookParseError('Uptime Kuma webhook body must be a JSON object');
  }
  const monitor = isRecord(payload.monitor) ? payload.monitor : null;
  const heartbeat = isRecord(payload.heartbeat) ? payload.heartbeat : null;
  if (monitor === null || heartbeat === null) {
    throw new WebhookParseError('Uptime Kuma payload needs monitor and heartbeat objects');
  }
  const name = readString(monitor.name) ?? readString(monitor.url);
  if (name === null) {
    throw new WebhookParseError('Uptime Kuma monitor name is required');
  }
  const rawStatus = heartbeat.status;
  if (rawStatus !== 0 && rawStatus !== 1) {
    throw new WebhookParseError('Unsupported Uptime Kuma heartbeat status');
  }
  const status = rawStatus === 0 ? 'firing' : 'resolved';
  const externalId =
    readString(monitor.id) ?? readString(monitor.monitorID) ?? readString(monitor.url);
  const at = parseTimestamp(heartbeat.time) ?? receivedAt;
  const labels = { monitor: name };
  return [
    {
      provider: 'uptime_kuma',
      externalId,
      dedupKey: `uptime_kuma:${shortHash({ externalId, name, url: monitor.url ?? null })}`,
      status,
      title: name,
      description: readString(heartbeat.msg) ?? '',
      severity: 'SEV2',
      serviceKey: readString(monitor.serviceKey),
      environment: null,
      labels,
      startedAt: status === 'firing' ? at : null,
      endedAt: status === 'resolved' ? at : null,
      sourceUrl: readString(monitor.url),
    },
  ];
}

export function parseIntegrationWebhook(
  type: IntegrationType,
  payload: unknown,
  receivedAt: Date,
): NormalizedAlert[] {
  switch (type) {
    case 'generic':
      return parseGenericWebhook(payload, receivedAt);
    case 'alertmanager':
      return parseAlertmanagerWebhook(payload, receivedAt);
    case 'uptime_kuma':
      return parseUptimeKumaWebhook(payload, receivedAt);
  }
}
