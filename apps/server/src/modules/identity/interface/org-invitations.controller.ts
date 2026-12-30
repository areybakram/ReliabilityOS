import {
  Body,
  Controller,
  Delete,
  HttpCode,
  Param,
  ParseUUIDPipe,
  Post,
  Req,
} from '@nestjs/common';
import {
  ApiBearerAuth,
  ApiCreatedResponse,
  ApiNoContentResponse,
  ApiOperation,
  ApiTags,
} from '@nestjs/swagger';
import type { FastifyRequest } from 'fastify';

import { InvitationService } from '../application/invitation.service';
import type { AuthContext } from '../application/auth-context';
import * as dto from './auth.dto';
import { CurrentAuth } from './current-auth.decorator';

@ApiTags('Organizations')
@ApiBearerAuth('bearerAuth')
@Controller('v1/orgs/:orgId/invitations')
export class OrgInvitationsController {
  constructor(private readonly invitations: InvitationService) {}

  @Post()
  @ApiOperation({ operationId: 'createInvitation' })
  @ApiCreatedResponse({ type: dto.InvitationSummary })
  create(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Body() body: dto.CreateInvitationRequest,
    @Req() request: FastifyRequest,
  ): Promise<dto.InvitationSummary> {
    return this.invitations.create(auth, orgId, body, request.ip);
  }

  @Delete(':invitationId')
  @HttpCode(204)
  @ApiOperation({ operationId: 'revokeInvitation' })
  @ApiNoContentResponse()
  revoke(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('invitationId', new ParseUUIDPipe()) invitationId: string,
    @Req() request: FastifyRequest,
  ): Promise<void> {
    return this.invitations.revoke(auth, orgId, invitationId, request.ip);
  }
}
