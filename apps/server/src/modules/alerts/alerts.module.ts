import { Module } from '@nestjs/common';

import { CatalogModule } from '../catalog/catalog.module';
import { IncidentsModule } from '../incidents/incidents.module';
import { TenancyModule } from '../tenancy/tenancy.module';
import { AlertsService } from './application/alerts.service';
import { AlertsRepository } from './infrastructure/alerts.repository';
import { AlertsController } from './interface/alerts.controller';

@Module({
  imports: [TenancyModule, CatalogModule, IncidentsModule],
  controllers: [AlertsController],
  providers: [AlertsService, AlertsRepository],
  exports: [AlertsService],
})
export class AlertsModule {}
