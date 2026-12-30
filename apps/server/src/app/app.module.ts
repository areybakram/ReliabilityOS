import { Module } from '@nestjs/common';

import { AppVersionModule } from './app-version/app-version.module';
import { AlertsModule } from '../modules/alerts/alerts.module';
import { AuditModule } from '../modules/audit/audit.module';
import { CatalogModule } from '../modules/catalog/catalog.module';
import { IdentityModule } from '../modules/identity/identity.module';
import { IncidentsModule } from '../modules/incidents/incidents.module';
import { IngestionModule } from '../modules/ingestion/ingestion.module';
import { IntegrationsModule } from '../modules/integrations/integrations.module';
import { RedisModule } from '../platform/cache/redis.module';
import { ClockModule } from '../platform/clock/clock.module';
import { PlatformConfigModule } from '../platform/config/config.module';
import { DatabaseModule } from '../platform/database/database.module';
import { EmailModule } from '../platform/email/email.module';
import { HealthModule } from '../platform/health/health.module';
import { IdempotencyModule } from '../platform/idempotency/idempotency.module';
import { LoggingModule } from '../platform/logging/logging.module';
import { OutboxModule } from '../platform/outbox/outbox.module';

@Module({
  imports: [
    PlatformConfigModule,
    ClockModule,
    LoggingModule,
    DatabaseModule,
    RedisModule,
    EmailModule,
    OutboxModule,
    IdempotencyModule,
    AuditModule,
    IdentityModule,
    CatalogModule,
    IntegrationsModule,
    IncidentsModule,
    AlertsModule,
    IngestionModule,
    AppVersionModule,
    HealthModule,
  ],
})
export class AppModule {}
