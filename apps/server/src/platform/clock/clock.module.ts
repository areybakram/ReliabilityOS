import { Global, Module } from '@nestjs/common';

import { APP_CLOCK, SystemClock } from './clock';

@Global()
@Module({
  providers: [{ provide: APP_CLOCK, useClass: SystemClock }],
  exports: [APP_CLOCK],
})
export class ClockModule {}
