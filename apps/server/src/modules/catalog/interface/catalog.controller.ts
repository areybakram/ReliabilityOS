import {
  Body,
  Controller,
  Get,
  HttpCode,
  Param,
  ParseUUIDPipe,
  Patch,
  Post,
  Put,
} from '@nestjs/common';
import {
  ApiBearerAuth,
  ApiCreatedResponse,
  ApiOkResponse,
  ApiOperation,
  ApiTags,
} from '@nestjs/swagger';

import { CurrentAuth } from '../../../platform/security/current-auth.decorator';
import type { AuthContext } from '../../../platform/security/auth-context';
import { CatalogService } from '../application/catalog.service';
import * as dto from './catalog.dto';

@ApiTags('Catalog')
@ApiBearerAuth('bearerAuth')
@Controller('v1/orgs/:orgId')
export class CatalogController {
  constructor(private readonly catalog: CatalogService) {}

  @Get('clients')
  @ApiOperation({ operationId: 'listClients' })
  @ApiOkResponse({ type: [dto.ClientResponse] })
  listClients(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
  ): Promise<dto.ClientResponse[]> {
    return this.catalog.listClients(auth, orgId);
  }

  @Post('clients')
  @ApiOperation({ operationId: 'createClient' })
  @ApiCreatedResponse({ type: dto.ClientResponse })
  createClient(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Body() body: dto.CreateClientRequest,
  ): Promise<dto.ClientResponse> {
    return this.catalog.createClient(auth, orgId, body);
  }

  @Patch('clients/:clientId')
  @ApiOperation({ operationId: 'updateClient' })
  @ApiOkResponse({ type: dto.ClientResponse })
  updateClient(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('clientId', new ParseUUIDPipe()) clientId: string,
    @Body() body: dto.UpdateClientRequest,
  ): Promise<dto.ClientResponse> {
    return this.catalog.updateClient(auth, orgId, clientId, body);
  }

  @Post('projects')
  @ApiOperation({ operationId: 'createProject' })
  @ApiCreatedResponse({ type: dto.ProjectResponse })
  createProject(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Body() body: dto.CreateProjectRequest,
  ): Promise<dto.ProjectResponse> {
    return this.catalog.createProject(auth, orgId, body);
  }

  @Post('services')
  @ApiOperation({ operationId: 'createService' })
  @ApiCreatedResponse({ type: dto.ServiceAdminResponse })
  createService(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Body() body: dto.CreateServiceRequest,
  ): Promise<dto.ServiceAdminResponse> {
    return this.catalog.createService(auth, orgId, body);
  }

  @Patch('services/:serviceId')
  @ApiOperation({ operationId: 'updateService' })
  @ApiOkResponse({ type: dto.ServiceAdminResponse })
  updateService(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('serviceId', new ParseUUIDPipe()) serviceId: string,
    @Body() body: dto.UpdateServiceRequest,
  ): Promise<dto.ServiceAdminResponse> {
    return this.catalog.updateService(auth, orgId, serviceId, body);
  }

  @Post('services/:serviceId/archive')
  @HttpCode(200)
  @ApiOperation({ operationId: 'archiveService' })
  @ApiOkResponse({ type: dto.ServiceAdminResponse })
  archiveService(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('serviceId', new ParseUUIDPipe()) serviceId: string,
  ): Promise<dto.ServiceAdminResponse> {
    return this.catalog.archiveService(auth, orgId, serviceId);
  }

  @Put('services/:serviceId/dependencies')
  @ApiOperation({ operationId: 'setServiceDependencies' })
  @ApiOkResponse({ type: dto.DependenciesResponse })
  setDependencies(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('serviceId', new ParseUUIDPipe()) serviceId: string,
    @Body() body: dto.SetDependenciesRequest,
  ): Promise<dto.DependenciesResponse> {
    return this.catalog.setDependencies(auth, orgId, serviceId, body);
  }
}
