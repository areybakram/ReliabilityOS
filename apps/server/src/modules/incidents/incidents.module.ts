import { Module } from '@nestjs/common';

import { CatalogModule } from '../catalog/catalog.module';
import { IdentityModule } from '../identity/identity.module';
import { TenancyModule } from '../tenancy/tenancy.module';
import { IncidentsService } from './application/incidents.service';
import { IncidentsRepository } from './infrastructure/incidents.repository';
import {
  IncidentRespondersController,
  IncidentsController,
} from './interface/incidents.controller';
import { ServiceReadController } from './interface/service-read.controller';

@Module({
  imports: [TenancyModule, CatalogModule, IdentityModule],
  controllers: [IncidentsController, IncidentRespondersController, ServiceReadController],
  providers: [IncidentsService, IncidentsRepository],
  exports: [IncidentsService],
})
export class IncidentsModule {}
