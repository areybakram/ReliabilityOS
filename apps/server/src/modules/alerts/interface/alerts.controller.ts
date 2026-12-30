import { Controller, Get, Param, ParseUUIDPipe, Query } from '@nestjs/common';
import { ApiBearerAuth, ApiOkResponse, ApiOperation, ApiTags } from '@nestjs/swagger';

import type { AuthContext } from '../../../platform/security/auth-context';
import { CurrentAuth } from '../../../platform/security/current-auth.decorator';
import { AlertsService } from '../application/alerts.service';
import * as dto from './alerts.dto';

@ApiTags('Incidents')
@ApiBearerAuth('bearerAuth')
@Controller('v1/orgs/:orgId/incidents/:incidentId')
export class AlertsController {
  constructor(private readonly alerts: AlertsService) {}

  @Get('alerts')
  @ApiOperation({ operationId: 'listIncidentAlerts' })
  @ApiOkResponse({ type: dto.AlertPageDto })
  list(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Query() query: dto.AlertListQueryDto,
  ): Promise<dto.AlertPageDto> {
    return this.alerts.listIncidentAlerts(auth, orgId, incidentId, query);
  }

  @Get('alerts/:alertId')
  @ApiOperation({ operationId: 'getIncidentAlert' })
  @ApiOkResponse({ type: dto.AlertDetailDto })
  detail(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Param('alertId', new ParseUUIDPipe()) alertId: string,
  ): Promise<dto.AlertDetailDto> {
    return this.alerts.getIncidentAlert(auth, orgId, incidentId, alertId);
  }

  @Get('alert-series')
  @ApiOperation({ operationId: 'getIncidentAlertSeries' })
  @ApiOkResponse({ type: dto.TimeSeriesDto })
  series(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Query() query: dto.AlertSeriesQueryDto,
  ): Promise<dto.TimeSeriesDto> {
    return this.alerts.getIncidentAlertSeries(auth, orgId, incidentId, query);
  }
}
