import { Module } from '@nestjs/common';

import { CatalogModule } from '../catalog/catalog.module';
import { TenancyModule } from '../tenancy/tenancy.module';
import { IntegrationsService } from './application/integrations.service';
import { IntegrationsController } from './interface/integrations.controller';

@Module({
  imports: [TenancyModule, CatalogModule],
  controllers: [IntegrationsController],
  providers: [IntegrationsService],
  exports: [IntegrationsService],
})
export class IntegrationsModule {}
