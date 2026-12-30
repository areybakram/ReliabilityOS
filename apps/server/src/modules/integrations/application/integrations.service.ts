import { createHash, randomBytes, timingSafeEqual } from 'node:crypto';

import {
  ConflictException,
  Inject,
  Injectable,
  NotFoundException,
  UnauthorizedException,
} from '@nestjs/common';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { DatabaseService } from '../../../platform/database/database.service';
import type { NormalizedAlert } from '../../../platform/domain/normalized-alert';
import type { Severity } from '../../../platform/domain/severity';
import type { AuthContext } from '../../../platform/security/auth-context';
import { v7 as uuidv7 } from 'uuid';
import { CatalogService } from '../../catalog/application/catalog.service';
import { TenancyService } from '../../tenancy/application/tenancy.service';
import { parseIntegrationWebhook, type IntegrationType } from '../domain/adapters';
import * as dto from '../interface/integrations.dto';

export interface IntegrationRecord {
  readonly id: string;
  readonly name: string;
  readonly type: IntegrationType;
  readonly endpointId: string;
  readonly defaultServiceId: string | null;
  readonly defaultSeverity: Severity;
  readonly enabled: boolean;
  readonly lastEventAt: Date | null;
  readonly createdAt: Date;
}

export interface ResolvedIntegration {
  readonly integrationId: string;
  readonly orgId: string;
  readonly type: IntegrationType;
  readonly defaultServiceId: string | null;
  readonly defaultSeverity: Severity;
  readonly enabled: boolean;
}

interface IntegrationRow {
  id: string;
  name: string;
  type: string;
  endpoint_id: string;
  secret_hash?: string;
  default_service_id: string | null;
  default_severity: string;
  enabled: boolean;
  last_event_at: Date | null;
  created_at: Date;
}

function hashSecret(secret: string): string {
  return createHash('sha256').update(secret, 'utf8').digest('hex');
}

function secretsMatch(candidate: string, expectedHash: string): boolean {
  const actual = Buffer.from(hashSecret(candidate), 'hex');
  const expected = Buffer.from(expectedHash, 'hex');
  return actual.length === expected.length && timingSafeEqual(actual, expected);
}

function newSecret(): string {
  return `int_${randomBytes(24).toString('base64url')}`;
}

@Injectable()
export class IntegrationsService {
  constructor(
    @Inject(APP_CLOCK) private readonly clock: Clock,
    private readonly database: DatabaseService,
    private readonly tenancy: TenancyService,
    private readonly catalog: CatalogService,
  ) {}

  async create(
    auth: AuthContext,
    orgId: string,
    input: dto.CreateIntegrationRequest,
  ): Promise<dto.IntegrationCreatedResponse> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'integrations.manage');
    if (input.defaultServiceId !== undefined) {
      const service = await this.catalog.getServiceInternal(orgId, input.defaultServiceId);
      if (service === null || service.archivedAt !== null) {
        throw new NotFoundException({ code: 'service_not_found', message: 'Service not found' });
      }
    }
    const now = this.clock.now();
    const id = uuidv7();
    const endpointId = uuidv7();
    const secret = newSecret();
    try {
      await this.database.withOrgContext(orgId, auth.userId, async (client) => {
        await client.query(
          `insert into integrations
             (id, org_id, name, type, endpoint_id, secret_hash, default_service_id,
              default_severity, enabled, created_at, updated_at)
           values ($1, $2, $3, $4, $5, $6, $7, $8, true, $9, $9)`,
          [
            id,
            orgId,
            input.name.trim(),
            input.type,
            endpointId,
            hashSecret(secret),
            input.defaultServiceId ?? null,
            input.defaultSeverity ?? 'SEV3',
            now,
          ],
        );
      });
    } catch (error) {
      if (
        typeof error === 'object' &&
        error !== null &&
        'code' in error &&
        (error as { code?: unknown }).code === '23505'
      ) {
        throw new ConflictException({
          code: 'integration_exists',
          message: 'Integration name already exists',
        });
      }
      throw error;
    }
    return {
      id,
      name: input.name.trim(),
      type: input.type,
      endpointId,
      endpointPath: `/v1/ingest/${endpointId}`,
      secret,
      defaultServiceId: input.defaultServiceId ?? null,
      defaultSeverity: input.defaultSeverity ?? 'SEV3',
      enabled: true,
      lastEventAt: null,
      createdAt: now,
    };
  }

  async list(auth: AuthContext, orgId: string): Promise<dto.IntegrationResponse[]> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'integrations.manage');
    const rows = await this.database.withOrgContext(orgId, auth.userId, async (client) =>
      client.query<IntegrationRow>(
        `select id, name, type, endpoint_id, default_service_id, default_severity,
                enabled, last_event_at, created_at
           from integrations where org_id = $1 order by created_at asc`,
        [orgId],
      ),
    );
    return rows.rows.map((row) => this.toResponse(row));
  }

  async rotateSecret(
    auth: AuthContext,
    orgId: string,
    integrationId: string,
  ): Promise<dto.IntegrationCreatedResponse> {
    await this.tenancy.requirePermission(orgId, auth.userId, 'integrations.manage');
    const secret = newSecret();
    const now = this.clock.now();
    const updated = await this.database.withOrgContext(orgId, auth.userId, async (client) => {
      const result = await client.query<IntegrationRow>(
        `update integrations
            set secret_hash = $3, secret_rotated_at = $4, updated_at = $4
          where id = $1 and org_id = $2
          returning id, name, type, endpoint_id, default_service_id, default_severity,
                    enabled, last_event_at, created_at`,
        [integrationId, orgId, hashSecret(secret), now],
      );
      return result.rows[0];
    });
    if (updated === undefined) {
      throw new NotFoundException({
        code: 'integration_not_found',
        message: 'Integration not found',
      });
    }
    return {
      id: updated.id,
      name: updated.name,
      type: updated.type as IntegrationType,
      endpointId: updated.endpoint_id,
      endpointPath: `/v1/ingest/${updated.endpoint_id}`,
      secret,
      defaultServiceId: updated.default_service_id,
      defaultSeverity: updated.default_severity as Severity,
      enabled: updated.enabled,
      lastEventAt: updated.last_event_at,
      createdAt: updated.created_at,
    };
  }

  async resolveEndpoint(endpointId: string, secret: string): Promise<ResolvedIntegration> {
    if (!/^[0-9a-f-]{36}$/i.test(endpointId)) {
      throw new UnauthorizedException({
        code: 'invalid_integration',
        message: 'Invalid integration credentials',
      });
    }
    const result = await this.database.pool.query<{
      integration_id: string;
      org_id: string;
      type: string;
      secret_hash: string;
      default_service_id: string | null;
      default_severity: string;
      enabled: boolean;
    }>(
      `select integration_id, org_id, type, secret_hash, default_service_id,
              default_severity, enabled
         from public.integration_lookup_by_endpoint($1::uuid)`,
      [endpointId],
    );
    const row = result.rows[0];
    if (row === undefined || !row.enabled || !secretsMatch(secret, row.secret_hash)) {
      throw new UnauthorizedException({
        code: 'invalid_integration',
        message: 'Invalid integration credentials',
      });
    }
    return {
      integrationId: row.integration_id,
      orgId: row.org_id,
      type: row.type as IntegrationType,
      defaultServiceId: row.default_service_id,
      defaultSeverity: row.default_severity as Severity,
      enabled: row.enabled,
    };
  }

  async getIntegrationInternal(
    orgId: string,
    integrationId: string,
  ): Promise<IntegrationRecord | null> {
    const row = await this.database.withOrgContext(orgId, null, async (client) => {
      const result = await client.query<IntegrationRow>(
        `select id, name, type, endpoint_id, default_service_id, default_severity,
                enabled, last_event_at, created_at
           from integrations where id = $1 and org_id = $2`,
        [integrationId, orgId],
      );
      return result.rows[0];
    });
    if (row === undefined) {
      return null;
    }
    return {
      id: row.id,
      name: row.name,
      type: row.type as IntegrationType,
      endpointId: row.endpoint_id,
      defaultServiceId: row.default_service_id,
      defaultSeverity: row.default_severity as Severity,
      enabled: row.enabled,
      lastEventAt: row.last_event_at,
      createdAt: row.created_at,
    };
  }

  parseWebhook(type: IntegrationType, payload: unknown, receivedAt: Date): NormalizedAlert[] {
    return parseIntegrationWebhook(type, payload, receivedAt);
  }

  buildTestAlerts(integration: IntegrationRecord, now: Date): NormalizedAlert[] {
    return [
      {
        provider: 'test',
        externalId: `test-${integration.id}`,
        dedupKey: `test:${integration.id}`,
        status: 'firing',
        title: `Test event from ${integration.name}`,
        description: 'Test event created from integration settings. It does not page anyone.',
        severity: integration.defaultSeverity,
        serviceKey: null,
        environment: 'test',
        labels: { test: 'true' },
        startedAt: now,
        endedAt: null,
        sourceUrl: null,
      },
    ];
  }

  async recordEventReceived(orgId: string, integrationId: string, now: Date): Promise<void> {
    await this.database.withOrgContext(orgId, null, async (client) => {
      await client.query(
        `update integrations set last_event_at = $3, updated_at = $3
          where id = $1 and org_id = $2`,
        [integrationId, orgId, now],
      );
    });
  }

  private toResponse(row: IntegrationRow): dto.IntegrationResponse {
    return {
      id: row.id,
      name: row.name,
      type: row.type as IntegrationType,
      endpointId: row.endpoint_id,
      endpointPath: `/v1/ingest/${row.endpoint_id}`,
      defaultServiceId: row.default_service_id,
      defaultSeverity: row.default_severity as Severity,
      enabled: row.enabled,
      lastEventAt: row.last_event_at,
      createdAt: row.created_at,
    };
  }
}
