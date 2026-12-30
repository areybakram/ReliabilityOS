import { Body, Controller, Get, HttpCode, Param, ParseUUIDPipe, Post } from '@nestjs/common';
import {
  ApiBearerAuth,
  ApiCreatedResponse,
  ApiOkResponse,
  ApiOperation,
  ApiTags,
} from '@nestjs/swagger';

import type { AuthContext } from '../../../platform/security/auth-context';
import { CurrentAuth } from '../../../platform/security/current-auth.decorator';
import { IntegrationsService } from '../application/integrations.service';
import * as dto from './integrations.dto';

@ApiTags('Integrations')
@ApiBearerAuth('bearerAuth')
@Controller('v1/orgs/:orgId/integrations')
export class IntegrationsController {
  constructor(private readonly integrations: IntegrationsService) {}

  @Get()
  @ApiOperation({ operationId: 'listIntegrations' })
  @ApiOkResponse({ type: [dto.IntegrationResponse] })
  list(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
  ): Promise<dto.IntegrationResponse[]> {
    return this.integrations.list(auth, orgId);
  }

  @Post()
  @ApiOperation({ operationId: 'createIntegration' })
  @ApiCreatedResponse({ type: dto.IntegrationCreatedResponse })
  create(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Body() body: dto.CreateIntegrationRequest,
  ): Promise<dto.IntegrationCreatedResponse> {
    return this.integrations.create(auth, orgId, body);
  }

  @Post(':integrationId/rotate-secret')
  @HttpCode(200)
  @ApiOperation({ operationId: 'rotateIntegrationSecret' })
  @ApiOkResponse({ type: dto.RotateIntegrationSecretResponse })
  rotate(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('integrationId', new ParseUUIDPipe()) integrationId: string,
  ): Promise<dto.RotateIntegrationSecretResponse> {
    return this.integrations.rotateSecret(auth, orgId, integrationId);
  }
}
