import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  Param,
  ParseUUIDPipe,
  Post,
} from '@nestjs/common';
import {
  ApiBearerAuth,
  ApiCreatedResponse,
  ApiNoContentResponse,
  ApiOkResponse,
  ApiOperation,
  ApiTags,
} from '@nestjs/swagger';

import { Public } from '../../../platform/security/public.decorator';
import { AuthService } from '../application/auth.service';
import type { AuthContext } from '../application/auth-context';
import * as dto from './auth.dto';
import { CurrentAuth } from './current-auth.decorator';

@ApiTags('Auth')
@Controller('v1/auth')
export class AuthController {
  constructor(private readonly auth: AuthService) {}

  @Public()
  @Post('register')
  @ApiOperation({ operationId: 'registerOwnerAccount' })
  @ApiCreatedResponse({ type: dto.AuthSession })
  register(@Body() body: dto.RegisterRequest): Promise<dto.AuthSession> {
    return this.auth.register(body);
  }

  @Public()
  @Post('login')
  @HttpCode(200)
  @ApiOperation({ operationId: 'login' })
  @ApiOkResponse({ type: dto.LoginResult })
  login(@Body() body: dto.LoginRequest): Promise<dto.LoginResult> {
    return this.auth.login(body);
  }

  @Public()
  @Post('mfa/verify')
  @HttpCode(200)
  @ApiOperation({ operationId: 'verifyMfaChallenge' })
  @ApiOkResponse({ type: dto.AuthSession })
  verifyMfa(@Body() body: dto.MfaVerifyRequest): Promise<dto.AuthSession> {
    return this.auth.verifyMfa(body);
  }

  @Public()
  @Post('mfa/recovery')
  @HttpCode(200)
  @ApiOperation({ operationId: 'completeMfaWithRecoveryCode' })
  @ApiOkResponse({ type: dto.AuthSession })
  verifyRecovery(@Body() body: dto.MfaRecoveryRequest): Promise<dto.AuthSession> {
    return this.auth.verifyRecovery(body);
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
  logout(@Body() body: dto.LogoutRequest): Promise<void> {
    return this.auth.logout(body.refreshToken);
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
