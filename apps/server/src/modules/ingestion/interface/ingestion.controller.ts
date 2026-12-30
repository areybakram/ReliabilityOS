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
  UnauthorizedException,
} from '@nestjs/common';
import {
  ApiAcceptedResponse,
  ApiBearerAuth,
  ApiOkResponse,
  ApiOperation,
  ApiTags,
} from '@nestjs/swagger';

import type { AuthContext } from '../../../platform/security/auth-context';
import { CurrentAuth } from '../../../platform/security/current-auth.decorator';
import { Public } from '../../../platform/security/public.decorator';
import { IngestionService } from '../application/ingestion.service';
import * as dto from './ingestion.dto';

@ApiTags('Ingest')
@Controller('v1/ingest')
export class IngestController {
  constructor(private readonly ingestion: IngestionService) {}

  @Public()
  @Post(':integrationId')
  @HttpCode(202)
  @ApiOperation({ operationId: 'ingestEvent' })
  @ApiAcceptedResponse({ type: dto.IngestAcceptedDto })
  ingest(
    @Param('integrationId') integrationId: string,
    @Headers('authorization') authorization: string | undefined,
    @Headers('content-type') contentType: string | undefined,
    @Body() body: unknown,
  ): Promise<dto.IngestAcceptedDto> {
    if (authorization === undefined || !authorization.startsWith('Bearer ')) {
      throw new UnauthorizedException({
        code: 'invalid_integration',
        message: 'Invalid integration credentials',
      });
    }
    const secret = authorization.slice('Bearer '.length).trim();
    return this.ingestion.ingest(integrationId, secret, contentType, body);
  }
}

@ApiTags('Integrations')
@ApiBearerAuth('bearerAuth')
@Controller('v1/orgs/:orgId/integrations')
export class IntegrationTestController {
  constructor(private readonly ingestion: IngestionService) {}

  @Post(':integrationId/test')
  @HttpCode(202)
  @ApiOperation({ operationId: 'sendIntegrationTestEvent' })
  @ApiAcceptedResponse({ type: dto.IngestAcceptedDto })
  test(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('integrationId', new ParseUUIDPipe()) integrationId: string,
  ): Promise<dto.IngestAcceptedDto> {
    return this.ingestion.submitTestEvent(auth, orgId, integrationId);
  }
}

@ApiTags('Ingest')
@ApiBearerAuth('bearerAuth')
@Controller('v1/orgs/:orgId/ingestion')
export class DeadLettersController {
  constructor(private readonly ingestion: IngestionService) {}

  @Get('dead-letters')
  @ApiOperation({ operationId: 'listDeadLetters' })
  @ApiOkResponse({ type: dto.DeadLetterPageDto })
  list(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Query() query: dto.DeadLetterQueryDto,
  ): Promise<dto.DeadLetterPageDto> {
    return this.ingestion.listDeadLetters(auth, orgId, query);
  }

  @Post('dead-letters/:rawEventId/replay')
  @HttpCode(202)
  @ApiOperation({ operationId: 'replayDeadLetter' })
  @ApiAcceptedResponse({ type: dto.ReplayAcceptedDto })
  replay(
    @CurrentAuth() auth: AuthContext,
    @Param('orgId', new ParseUUIDPipe()) orgId: string,
    @Param('rawEventId', new ParseUUIDPipe()) rawEventId: string,
  ): Promise<dto.ReplayAcceptedDto> {
    return this.ingestion.replayDeadLetter(auth, orgId, rawEventId);
  }
}
