import { Injectable } from '@nestjs/common';

import { OutboxHandlerError } from '../../../platform/outbox/outbox';
import { AlertsService } from '../../alerts/application/alerts.service';
import { IntegrationsService } from '../../integrations/application/integrations.service';
import { IngestionRepository } from '../infrastructure/ingestion.repository';

interface RawEventOutboxPayload {
  readonly rawEventId: string;
  readonly orgId: string;
  readonly receivedAt: Date;
}

function parsePayload(payload: Record<string, unknown>): RawEventOutboxPayload | null {
  const rawEventId = payload.rawEventId;
  const orgId = payload.orgId;
  const rawReceivedAt = payload.receivedAt;
  if (
    typeof rawEventId !== 'string' ||
    typeof orgId !== 'string' ||
    typeof rawReceivedAt !== 'string'
  ) {
    return null;
  }
  const receivedAt = new Date(rawReceivedAt);
  if (Number.isNaN(receivedAt.getTime())) {
    return null;
  }
  return { rawEventId, orgId, receivedAt };
}

@Injectable()
export class IngestionProcessorService {
  constructor(
    private readonly repository: IngestionRepository,
    private readonly integrations: IntegrationsService,
    private readonly alerts: AlertsService,
  ) {}

  async handle(payload: Record<string, unknown>): Promise<void> {
    const parsed = parsePayload(payload);
    if (parsed === null) {
      throw new OutboxHandlerError(
        'Malformed raw_event.process payload',
        'malformed_raw_event_payload',
        false,
      );
    }
    const rawEvent = await this.repository.findForProcess(
      parsed.orgId,
      parsed.rawEventId,
      parsed.receivedAt,
    );
    if (rawEvent === null) {
      throw new OutboxHandlerError(
        'Raw event not found for processing',
        'raw_event_not_found',
        false,
      );
    }
    if (rawEvent.state === 'processed') {
      return;
    }
    try {
      const integration = await this.integrations.getIntegrationInternal(
        parsed.orgId,
        rawEvent.integrationId,
      );
      await this.alerts.processAlerts({
        orgId: parsed.orgId,
        integrationId: rawEvent.integrationId,
        defaultServiceId: integration?.defaultServiceId ?? null,
        alerts: rawEvent.normalized,
        isTest: rawEvent.isTest,
        receivedAt: rawEvent.receivedAt,
      });
      await this.repository.markProcessed(parsed.orgId, rawEvent.id, rawEvent.receivedAt);
    } catch {
      await this.repository.recordAttemptFailure(
        parsed.orgId,
        rawEvent.id,
        rawEvent.receivedAt,
        'processing_failed',
      );
      throw new OutboxHandlerError('Raw event processing failed', 'processing_failed', true);
    }
  }

  async handleDeadLetter(payload: Record<string, unknown>, errorCode: string): Promise<void> {
    const parsed = parsePayload(payload);
    if (parsed === null) {
      return;
    }
    await this.repository.markDeadLetter(
      parsed.orgId,
      parsed.rawEventId,
      parsed.receivedAt,
      errorCode,
    );
  }
}
