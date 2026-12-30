import { Injectable, Module, type OnModuleInit } from '@nestjs/common';

import { OutboxRelayService } from '../../platform/outbox/outbox-relay.service';
import { OutboxModule } from '../../platform/outbox/outbox.module';
import { AlertsModule } from '../alerts/alerts.module';
import { IntegrationsModule } from '../integrations/integrations.module';
import { TenancyModule } from '../tenancy/tenancy.module';
import { IngestionProcessorService } from './application/ingestion-processor.service';
import { IngestionRateLimitService } from './application/ingestion-rate-limit.service';
import { IngestionService } from './application/ingestion.service';
import { IngestionRepository } from './infrastructure/ingestion.repository';
import { RAW_EVENT_PROCESS_TOPIC } from './infrastructure/ingestion.constants';
import {
  DeadLettersController,
  IngestController,
  IntegrationTestController,
} from './interface/ingestion.controller';

@Injectable()
class IngestionHandlerRegistrar implements OnModuleInit {
  constructor(
    private readonly relay: OutboxRelayService,
    private readonly processor: IngestionProcessorService,
  ) {}

  onModuleInit(): void {
    this.relay.registerHandler(RAW_EVENT_PROCESS_TOPIC, {
      handle: (payload) => this.processor.handle(payload),
      onDeadLetter: (payload, code) => this.processor.handleDeadLetter(payload, code),
    });
  }
}

@Module({
  imports: [TenancyModule, IntegrationsModule, AlertsModule, OutboxModule],
  controllers: [IngestController, IntegrationTestController, DeadLettersController],
  providers: [
    IngestionService,
    IngestionProcessorService,
    IngestionRateLimitService,
    IngestionRepository,
    IngestionHandlerRegistrar,
  ],
  exports: [IngestionService],
})
export class IngestionModule {}
