import {
  Body,
  Controller,
  Get,
  Headers,
  HttpCode,
  Param,
  ParseUUIDPipe,
  Post,
  Query,
} from '@nestjs/common';
import {
  ApiBearerAuth,
  ApiBody,
  ApiCreatedResponse,
  ApiOkResponse,
  ApiOperation,
  ApiTags,
} from '@nestjs/swagger';

import type { AuthContext } from '../../../platform/security/auth-context';
import { CurrentAuth } from '../../../platform/security/current-auth.decorator';
import { IncidentsService } from '../application/incidents.service';
import * as dto from './incidents.dto';

@ApiTags('Incidents')
@ApiBearerAuth('bearerAuth')
@Controller('v1/orgs/:orgId/incidents')
export class IncidentsController {
  constructor(private readonly incidents: IncidentsService) {}

  @Get()
  @ApiOperation({ operationId: 'listIncidents' })
  @ApiOkResponse({ type: dto.IncidentPageDto })
  list(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Query() query: dto.IncidentListQueryDto,
  ): Promise<dto.IncidentPageDto> {
    return this.incidents.listIncidents(auth, orgId, query);
  }

  @Post()
  @ApiOperation({ operationId: 'createIncident' })
  @ApiCreatedResponse({ type: dto.IncidentDetailDto })
  create(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Body() body: dto.CreateIncidentRequest,
    @Headers('idempotency-key') idempotencyKey: string | undefined,
  ): Promise<dto.IncidentDetailDto> {
    return this.incidents.declare(auth, orgId, body, idempotencyKey);
  }

  @Get('filter-options')
  @ApiOperation({ operationId: 'getIncidentFilterOptions' })
  @ApiOkResponse({ type: dto.IncidentFilterOptionsDto })
  filterOptions(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
  ): Promise<dto.IncidentFilterOptionsDto> {
    return this.incidents.filterOptions(auth, orgId);
  }

  @Get(':incidentId')
  @ApiOperation({ operationId: 'getIncident' })
  @ApiOkResponse({ type: dto.IncidentDetailDto })
  detail(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
  ): Promise<dto.IncidentDetailDto> {
    return this.incidents.getIncident(auth, orgId, incidentId);
  }

  @Get(':incidentId/timeline')
  @ApiOperation({ operationId: 'listIncidentTimeline' })
  @ApiOkResponse({ type: dto.TimelinePageDto })
  timeline(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Query() query: dto.TimelineQueryDto,
  ): Promise<dto.TimelinePageDto> {
    return this.incidents.listTimeline(auth, orgId, incidentId, query);
  }

  @Get(':incidentId/responders')
  @ApiOperation({ operationId: 'getIncidentResponders' })
  @ApiOkResponse({ type: dto.RespondersViewDto })
  responders(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
  ): Promise<dto.RespondersViewDto> {
    return this.incidents.getResponders(auth, orgId, incidentId);
  }

  @Post(':incidentId/acknowledge')
  @HttpCode(200)
  @ApiOperation({ operationId: 'acknowledgeIncident' })
  @ApiOkResponse({ type: dto.IncidentMutationResultDto })
  acknowledge(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Headers('idempotency-key') idempotencyKey: string | undefined,
    @Headers('if-match') ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.incidents.acknowledge(auth, orgId, incidentId, idempotencyKey, ifMatch);
  }

  @Post(':incidentId/assign')
  @HttpCode(200)
  @ApiOperation({ operationId: 'assignIncident' })
  @ApiOkResponse({ type: dto.IncidentMutationResultDto })
  assign(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Body() body: dto.AssignRequest,
    @Headers('idempotency-key') idempotencyKey: string | undefined,
    @Headers('if-match') ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.incidents.assign(auth, orgId, incidentId, body, idempotencyKey, ifMatch);
  }

  @Post(':incidentId/severity')
  @HttpCode(200)
  @ApiOperation({ operationId: 'changeIncidentSeverity' })
  @ApiOkResponse({ type: dto.IncidentMutationResultDto })
  severity(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Body() body: dto.ChangeSeverityRequest,
    @Headers('idempotency-key') idempotencyKey: string | undefined,
    @Headers('if-match') ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.incidents.changeSeverity(auth, orgId, incidentId, body, idempotencyKey, ifMatch);
  }

  @Post(':incidentId/notes')
  @HttpCode(200)
  @ApiOperation({ operationId: 'addIncidentNote' })
  @ApiOkResponse({ type: dto.IncidentMutationResultDto })
  note(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Body() body: dto.AddNoteRequest,
    @Headers('idempotency-key') idempotencyKey: string | undefined,
    @Headers('if-match') ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.incidents.addNote(auth, orgId, incidentId, body, idempotencyKey, ifMatch);
  }

  @Post(':incidentId/merge')
  @HttpCode(200)
  @ApiOperation({ operationId: 'mergeDuplicateIncident' })
  @ApiOkResponse({ type: dto.MergeResultDto })
  merge(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Body() body: dto.MergeRequest,
    @Headers('idempotency-key') idempotencyKey: string | undefined,
    @Headers('if-match') ifMatch: string | undefined,
  ): Promise<dto.MergeResultDto> {
    return this.incidents.merge(auth, orgId, incidentId, body, idempotencyKey, ifMatch);
  }

  @Post(':incidentId/resolve')
  @HttpCode(200)
  @ApiOperation({ operationId: 'resolveIncident' })
  @ApiBody({ type: dto.NoteOnlyRequest, required: false })
  @ApiOkResponse({ type: dto.IncidentMutationResultDto })
  resolve(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Body() body: dto.NoteOnlyRequest | undefined,
    @Headers('idempotency-key') idempotencyKey: string | undefined,
    @Headers('if-match') ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.incidents.resolve(
      auth,
      orgId,
      incidentId,
      body ?? new dto.NoteOnlyRequest(),
      idempotencyKey,
      ifMatch,
    );
  }

  @Post(':incidentId/reopen')
  @HttpCode(200)
  @ApiOperation({ operationId: 'reopenIncident' })
  @ApiBody({ type: dto.NoteOnlyRequest, required: false })
  @ApiOkResponse({ type: dto.IncidentMutationResultDto })
  reopen(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Body() body: dto.NoteOnlyRequest | undefined,
    @Headers('idempotency-key') idempotencyKey: string | undefined,
    @Headers('if-match') ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.incidents.reopen(
      auth,
      orgId,
      incidentId,
      body ?? new dto.NoteOnlyRequest(),
      idempotencyKey,
      ifMatch,
    );
  }
}

@ApiTags('Incidents')
@ApiBearerAuth('bearerAuth')
@Controller('v1/orgs/:orgId/incidents/:incidentId/responders')
export class IncidentRespondersController {
  constructor(private readonly incidents: IncidentsService) {}

  @Post(':userId')
  @HttpCode(200)
  @ApiOperation({ operationId: 'upsertIncidentResponder' })
  @ApiOkResponse({ type: dto.IncidentMutationResultDto })
  upsert(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('incidentId', new ParseUUIDPipe()) incidentId: string,
    @Param('userId', new ParseUUIDPipe()) userId: string,
    @Body() body: dto.ResponderUpsertRequest,
    @Headers('idempotency-key') idempotencyKey: string | undefined,
    @Headers('if-match') ifMatch: string | undefined,
  ): Promise<dto.IncidentMutationResultDto> {
    return this.incidents.upsertResponder(
      auth,
      orgId,
      incidentId,
      userId,
      body,
      idempotencyKey,
      ifMatch,
    );
  }
}
