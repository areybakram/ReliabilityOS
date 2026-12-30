import { Controller, Get, Query } from '@nestjs/common';
import { ApiOkResponse, ApiOperation, ApiResponse, ApiTags } from '@nestjs/swagger';

import { ErrorResponse } from '../../platform/http/error-response.dto';
import { serverResponseHeaders } from '../../platform/openapi/server-headers';
import { Public } from '../../platform/security/public.decorator';
import { AppVersionPolicy, AppVersionQuery } from './app-version.dto';
import { AppVersionService } from './app-version.service';

@Public()
@ApiTags('App')
@Controller('v1/app')
export class AppVersionController {
  constructor(private readonly appVersion: AppVersionService) {}

  @Get('version')
  @ApiOperation({
    operationId: 'getAppVersionPolicy',
    summary: 'Minimum supported app version and web destinations',
  })
  @ApiOkResponse({
    description: 'Version policy',
    type: AppVersionPolicy,
    headers: serverResponseHeaders,
  })
  @ApiResponse({
    status: 400,
    description: 'Validation failed',
    type: ErrorResponse,
    headers: serverResponseHeaders,
  })
  @ApiResponse({
    status: 429,
    description: 'Rate limited',
    type: ErrorResponse,
    headers: serverResponseHeaders,
  })
  @ApiResponse({
    status: 500,
    description: 'Unexpected server error',
    type: ErrorResponse,
    headers: serverResponseHeaders,
  })
  getVersion(@Query() query: AppVersionQuery): AppVersionPolicy {
    return this.appVersion.getPolicy(query);
  }
}
