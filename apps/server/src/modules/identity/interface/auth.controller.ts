import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  Param,
  ParseUUIDPipe,
  Post,
  Req,
} from '@nestjs/common';
import {
  ApiAcceptedResponse,
  ApiBearerAuth,
  ApiCreatedResponse,
  ApiNoContentResponse,
  ApiOkResponse,
  ApiOperation,
  ApiTags,
} from '@nestjs/swagger';
import type { FastifyRequest } from 'fastify';

import { Public } from '../../../platform/security/public.decorator';
import { AuthService } from '../application/auth.service';
import type { AuthContext } from '../application/auth-context';
import { InvitationService } from '../application/invitation.service';
import { PasswordResetService } from '../application/password-reset.service';
import * as dto from './auth.dto';
import { CurrentAuth } from './current-auth.decorator';

@ApiTags('Auth')
@Controller('v1/auth')
export class AuthController {
  constructor(
    private readonly auth: AuthService,
    private readonly passwords: PasswordResetService,
    private readonly invitations: InvitationService,
  ) {}

  @Public()
  @Post('register')
  @ApiOperation({ operationId: 'registerOwnerAccount' })
  @ApiCreatedResponse({ type: dto.AuthSession })
  register(
    @Body() body: dto.RegisterRequest,
    @Req() request: FastifyRequest,
  ): Promise<dto.AuthSession> {
    return this.auth.register(body, request.ip);
  }

  @Public()
  @Post('login')
  @HttpCode(200)
  @ApiOperation({ operationId: 'login' })
  @ApiOkResponse({ type: dto.LoginResult })
  login(@Body() body: dto.LoginRequest, @Req() request: FastifyRequest): Promise<dto.LoginResult> {
    return this.auth.login(body, request.ip);
  }

  @Public()
  @Post('password/forgot')
  @HttpCode(202)
  @ApiOperation({ operationId: 'requestPasswordReset' })
  @ApiAcceptedResponse({ description: 'Request accepted; same response for unknown addresses' })
  requestPasswordReset(
    @Body() body: dto.ForgotPasswordRequest,
    @Req() request: FastifyRequest,
  ): Promise<void> {
    return this.passwords.requestReset(body, request.ip);
  }

  @Public()
  @Post('password/reset')
  @HttpCode(204)
  @ApiOperation({ operationId: 'resetPassword' })
  @ApiNoContentResponse({ description: 'Password changed and existing sessions revoked' })
  resetPassword(
    @Body() body: dto.ResetPasswordRequest,
    @Req() request: FastifyRequest,
  ): Promise<void> {
    return this.passwords.resetPassword(body, request.ip);
  }

  @Public()
  @Get('invitations/:token')
  @ApiOperation({ operationId: 'getInvitationPreview' })
  @ApiOkResponse({ type: dto.InvitationPreview })
  previewInvitation(@Param('token') token: string): Promise<dto.InvitationPreview> {
    return this.invitations.preview(token);
  }

  @Public()
  @Post('invitations/:token/accept')
  @HttpCode(200)
  @ApiOperation({ operationId: 'acceptInvitation' })
  @ApiOkResponse({ type: dto.AuthSession })
  acceptInvitation(
    @Param('token') token: string,
    @Body() body: dto.AcceptInvitationRequest,
    @Req() request: FastifyRequest,
  ): Promise<dto.AuthSession> {
    return this.invitations.accept(token, body, request.ip);
  }

  @Public()
  @Post('mfa/verify')
  @HttpCode(200)
  @ApiOperation({ operationId: 'verifyMfaChallenge' })
  @ApiOkResponse({ type: dto.AuthSession })
  verifyMfa(
    @Body() body: dto.MfaVerifyRequest,
    @Req() request: FastifyRequest,
  ): Promise<dto.AuthSession> {
    return this.auth.verifyMfa(body, request.ip);
  }

  @Public()
  @Post('mfa/recovery')
  @HttpCode(200)
  @ApiOperation({ operationId: 'completeMfaWithRecoveryCode' })
  @ApiOkResponse({ type: dto.AuthSession })
  verifyRecovery(
    @Body() body: dto.MfaRecoveryRequest,
    @Req() request: FastifyRequest,
  ): Promise<dto.AuthSession> {
    return this.auth.verifyRecovery(body, request.ip);
  }

  @Public()
  @Post('refresh')
  @HttpCode(200)
  @ApiOperation({ operationId: 'refreshSession' })
  @ApiOkResponse({ type: dto.TokenPair })
  refresh(@Body() body: dto.RefreshRequest): Promise<dto.TokenPair> {
    return this.auth.refresh(body.refreshToken);
  }

  @Public()
  @Post('logout')
  @HttpCode(204)
  @ApiOperation({ operationId: 'logout' })
  @ApiNoContentResponse()
  logout(@Body() body: dto.LogoutRequest, @Req() request: FastifyRequest): Promise<void> {
    return this.auth.logout(body.refreshToken, request.ip);
  }

  @Post('mfa/totp/setup')
  @ApiBearerAuth('bearerAuth')
  @HttpCode(200)
  @ApiOperation({ operationId: 'startTotpEnrollment' })
  @ApiOkResponse({ type: dto.TotpSetup })
  startTotpSetup(@CurrentAuth() auth: AuthContext): Promise<dto.TotpSetup> {
    return this.auth.startTotpSetup(auth);
  }

  @Post('mfa/totp/enable')
  @ApiBearerAuth('bearerAuth')
  @HttpCode(200)
  @ApiOperation({ operationId: 'enableTotp' })
  @ApiOkResponse({ type: dto.MfaEnableResponse })
  enableTotp(
    @CurrentAuth() auth: AuthContext,
    @Body() body: dto.TotpEnableRequest,
  ): Promise<dto.MfaEnableResponse> {
    return this.auth.enableTotp(auth, body);
  }

  @Post('mfa/recovery-codes/regenerate')
  @ApiBearerAuth('bearerAuth')
  @HttpCode(200)
  @ApiOperation({ operationId: 'regenerateRecoveryCodes' })
  @ApiOkResponse({ type: dto.RecoveryCodeSet })
  regenerateRecoveryCodes(
    @CurrentAuth() auth: AuthContext,
    @Body() body: dto.RegenerateRecoveryCodesRequest,
  ): Promise<dto.RecoveryCodeSet> {
    return this.auth.regenerateRecoveryCodes(auth, body);
  }
}

@ApiTags('Me')
@ApiBearerAuth('bearerAuth')
@Controller('v1/me')
export class MeController {
  constructor(private readonly auth: AuthService) {}

  @Get()
  @ApiOperation({ operationId: 'getMe' })
  @ApiOkResponse({ type: dto.MeResponse })
  me(@CurrentAuth() auth: AuthContext): Promise<dto.MeResponse> {
    return this.auth.me(auth);
  }

  @Get('sessions')
  @ApiOperation({ operationId: 'listMySessions' })
  @ApiOkResponse({ type: dto.SessionList })
  listSessions(@CurrentAuth() auth: AuthContext): Promise<dto.SessionList> {
    return this.auth.listSessions(auth);
  }

  @Post('sessions/revoke-others')
  @HttpCode(200)
  @ApiOperation({ operationId: 'revokeOtherSessions' })
  @ApiOkResponse({ type: dto.RevokeOthersResponse })
  revokeOthers(@CurrentAuth() auth: AuthContext): Promise<dto.RevokeOthersResponse> {
    return this.auth.revokeOtherSessions(auth);
  }

  @Delete('sessions/:sessionId')
  @HttpCode(204)
  @ApiOperation({ operationId: 'revokeMySession' })
  @ApiNoContentResponse()
  revokeSession(
    @CurrentAuth() auth: AuthContext,
    @Param('sessionId', new ParseUUIDPipe()) sessionId: string,
  ): Promise<void> {
    return this.auth.revokeSession(auth, sessionId);
  }
}
