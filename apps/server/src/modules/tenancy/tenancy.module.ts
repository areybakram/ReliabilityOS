import { Module } from '@nestjs/common';

import { TenancyService } from './application/tenancy.service';

@Module({
  providers: [TenancyService],
  exports: [TenancyService],
})
export class TenancyModule {}
