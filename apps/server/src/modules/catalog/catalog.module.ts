import { Module } from '@nestjs/common';

import { TenancyModule } from '../tenancy/tenancy.module';
import { CatalogService } from './application/catalog.service';
import { CatalogRepository } from './infrastructure/catalog.repository';
import { CatalogController } from './interface/catalog.controller';

@Module({
  imports: [TenancyModule],
  controllers: [CatalogController],
  providers: [CatalogService, CatalogRepository],
  exports: [CatalogService],
})
export class CatalogModule {}
