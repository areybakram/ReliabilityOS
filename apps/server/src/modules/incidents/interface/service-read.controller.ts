import { Controller, Get, Param, ParseUUIDPipe, Query } from '@nestjs/common';
import { ApiBearerAuth, ApiOkResponse, ApiOperation, ApiTags } from '@nestjs/swagger';

import type { AuthContext } from '../../../platform/security/auth-context';
import { CurrentAuth } from '../../../platform/security/current-auth.decorator';
import { IncidentsService } from '../application/incidents.service';
import * as dto from './incidents.dto';

@ApiTags('Services')
@ApiBearerAuth('bearerAuth')
@Controller('v1/orgs/:orgId')
export class ServiceReadController {
  constructor(private readonly incidents: IncidentsService) {}

  @Get('services')
  @ApiOperation({ operationId: 'listServices' })
  @ApiOkResponse({ type: dto.ServiceListResponseDto })
  listServices(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Query() query: dto.ServiceListQueryDto,
  ): Promise<dto.ServiceListResponseDto> {
    return this.incidents.listServicesView(auth, orgId, query);
  }

  @Get('services/:serviceId')
  @ApiOperation({ operationId: 'getService' })
  @ApiOkResponse({ type: dto.ServiceDetailDto })
  getService(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('serviceId', new ParseUUIDPipe()) serviceId: string,
  ): Promise<dto.ServiceDetailDto> {
    return this.incidents.getServiceView(auth, orgId, serviceId);
  }

  @Get('clients/:clientId')
  @ApiOperation({ operationId: 'getClient' })
  @ApiOkResponse({ type: dto.ClientDetailDto })
  getClient(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('clientId', new ParseUUIDPipe()) clientId: string,
  ): Promise<dto.ClientDetailDto> {
    return this.incidents.getClientView(auth, orgId, clientId);
  }
}
