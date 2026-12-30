import { createHash } from 'node:crypto';

import {
  BadRequestException,
  Inject,
  Injectable,
  NotFoundException,
  UnauthorizedException,
  UnsupportedMediaTypeException,
} from '@nestjs/common';
import { v7 as uuidv7 } from 'uuid';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { DatabaseService } from '../../../platform/database/database.service';
import { WebhookParseError } from '../../../platform/domain/normalized-alert';
import type { AuthContext } from '../../../platform/security/auth-context';
import { IntegrationsService } from '../../integrations/application/integrations.service';
import { TenancyService } from '../../tenancy/application/tenancy.service';
import * as dto from '../interface/ingestion.dto';
import { IngestionRateLimitService } from './ingestion-rate-limit.service';
import { computeEventHash, IngestionRepository } from '../infrastructure/ingestion.repository';

const maxNestingDepth = 16;

function nestingDepth(value: unknown, depth = 0): number {
  if (depth > maxNestingDepth) {
    return depth;
  }
  if (Array.isArray(value)) {
    const items = value as unknown[];
    return items.reduce<number>((max, item) => Math.max(max, nestingDepth(item, depth + 1)), depth);
  }
  if (typeof value === 'object' && value !== null) {
    const items = Object.values(value as Record<string, unknown>);
    return items.reduce<number>((max, item) => Math.max(max, nestingDepth(item, depth + 1)), depth);
  }
  return depth;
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
export class IngestionService {
  constructor(
    @Inject(APP_CLOCK) private readonly clock: Clock,
    private readonly database: DatabaseService,
    private readonly integrations: IntegrationsService,
    private readonly tenancy: TenancyService,
    private readonly rateLimiter: IngestionRateLimitService,
    private readonly repository: IngestionRepository,
  ) {}

  async ingest(
    endpointId: string,
    secret: string | null,
    contentType: string | undefined,
    body: unknown,
  ): Promise<dto.IngestAcceptedDto> {
    if (contentType === undefined || !contentType.toLowerCase().includes('application/json')) {
      throw new UnsupportedMediaTypeException({
        code: 'unsupported_content_type',
        message: 'Ingestion requests must use application/json',
      });
    }
    if (secret === null || secret.length === 0) {
      throw new UnauthorizedException({
        code: 'invalid_integration',
        message: 'Invalid integration credentials',
      });
    }
    if (body === null || typeof body !== 'object' || nestingDepth(body) > maxNestingDepth) {
      throw new BadRequestException({
        code: 'invalid_event',
        message: 'Event body is invalid or too deeply nested',
      });
    }
    const integration = await this.integrations.resolveEndpoint(endpointId, secret);
    await this.rateLimiter.assertAllowed(integration.integrationId, integration.orgId);
    const now = this.clock.now();
    let normalized;
    try {
      normalized = this.integrations.parseWebhook(integration.type, body, now);
    } catch (error) {
      if (error instanceof WebhookParseError) {
        throw new BadRequestException({
          code: 'malformed_event',
          message: 'Event body could not be parsed by the integration adapter',
        });
      }
      throw error;
    }
    const eventHash = computeEventHash(normalized);
    const rawEventId = uuidv7();
    const result = await this.database.withOrgContext(integration.orgId, null, (client) =>
      this.repository.acceptEvent(client, {
        id: rawEventId,
        orgId: integration.orgId,
        integrationId: integration.integrationId,
        eventHash,
        provider: normalized[0]?.provider ?? integration.type,
        payload: body,
        normalized,
        isTest: false,
        receivedAt: now,
      }),
    );
    try {
      await this.integrations.recordEventReceived(
        integration.orgId,
        integration.integrationId,
        now,
      );
    } catch {
      // Integration metadata update must not turn a committed event into a failure.
    }
    return { accepted: true, eventId: result.rawEventId, duplicate: result.duplicate };
  }

  async submitTestEvent(
    auth: AuthContext,
    orgId: string,
    integrationId: string,
  ): Promise<dto.IngestAcceptedDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'integrations.manage');
    const integration = await this.integrations.getIntegrationInternal(orgId, integrationId);
    if (integration === null || !integration.enabled) {
      throw new NotFoundException({
        code: 'integration_not_found',
        message: 'Integration not found',
      });
    }
    const now = this.clock.now();
    const normalized = this.integrations.buildTestAlerts(integration, now);
    const eventHash = createHash('sha256')
      .update(JSON.stringify({ test: true, integrationId, at: now.toISOString() }), 'utf8')
      .digest('hex');
    const rawEventId = uuidv7();
    await this.database.withOrgContext(orgId, auth.userId, (client) =>
      this.repository.acceptEvent(client, {
        id: rawEventId,
        orgId,
        integrationId,
        eventHash,
        provider: 'test',
        payload: { test: true, integrationId },
        normalized,
        isTest: true,
        receivedAt: now,
      }),
    );
    try {
      await this.integrations.recordEventReceived(orgId, integrationId, now);
    } catch {
      // Best effort metadata.
    }
    return { accepted: true, eventId: rawEventId, duplicate: false };
  }

  async listDeadLetters(
    auth: AuthContext,
    orgId: string,
    query: dto.DeadLetterQueryDto,
  ): Promise<dto.DeadLetterPageDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'ingestion.manage');
    const limit = query.limit ?? 30;
    let cursor: { receivedAt: Date; id: string } | null = null;
    if (query.cursor !== undefined && query.cursor.length > 0) {
      const decoded = decodeCursor(query.cursor);
      const receivedAt = new Date(decoded.receivedAt ?? '');
      if (Number.isNaN(receivedAt.getTime()) || (decoded.id ?? '').length === 0) {
        throw new BadRequestException({ code: 'invalid_cursor', message: 'Invalid cursor' });
      }
      cursor = { receivedAt, id: decoded.id ?? '' };
    }
    const result = await this.repository.listDeadLetters(orgId, cursor, limit);
    return {
      serverNow: this.clock.now(),
      items: result.items.map((item) => ({
        id: item.id,
        integrationId: item.integrationId,
        provider: item.provider,
        receivedAt: item.receivedAt,
        attempts: item.attempts,
        lastError: item.lastError,
        deadLetteredAt: item.deadLetteredAt,
      })),
      hasMore: result.nextCursor !== null,
      nextCursor:
        result.nextCursor === null
          ? null
          : encodeCursor({
              receivedAt: result.nextCursor.receivedAt.toISOString(),
              id: result.nextCursor.id,
            }),
    };
  }

  async replayDeadLetter(
    auth: AuthContext,
    orgId: string,
    rawEventId: string,
  ): Promise<dto.ReplayAcceptedDto> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'ingestion.manage');
    await this.repository.replayDeadLetter(orgId, rawEventId);
    return { accepted: true, rawEventId };
  }
}
