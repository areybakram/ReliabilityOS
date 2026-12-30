import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsIn, IsOptional, IsString, IsUUID, MaxLength, MinLength } from 'class-validator';

import { severities, type Severity } from '../../../platform/domain/severity';
import type { IntegrationType } from '../domain/adapters';

export const integrationTypes: readonly IntegrationType[] = [
  'generic',
  'alertmanager',
  'uptime_kuma',
];

export class CreateIntegrationRequest {
  @ApiProperty({ minLength: 1, maxLength: 120 })
  @IsString()
  @MinLength(1)
  @MaxLength(120)
  name!: string;

  @ApiProperty({ enum: integrationTypes })
  @IsIn(integrationTypes)
  type!: IntegrationType;

  @ApiPropertyOptional({ format: 'uuid' })
  @IsOptional()
  @IsUUID()
  defaultServiceId?: string;

  @ApiPropertyOptional({ enum: severities })
  @IsOptional()
  @IsIn(severities)
  defaultSeverity?: Severity;
}

export class IntegrationResponse {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  name!: string;

  @ApiProperty({ enum: integrationTypes })
  type!: IntegrationType;

  @ApiProperty({ format: 'uuid' })
  endpointId!: string;

  @ApiProperty()
  endpointPath!: string;

  @ApiProperty({ type: String, nullable: true, format: 'uuid' })
  defaultServiceId!: string | null;

  @ApiProperty({ enum: severities })
  defaultSeverity!: Severity;

  @ApiProperty()
  enabled!: boolean;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  lastEventAt!: Date | null;

  @ApiProperty({ type: String, format: 'date-time' })
  createdAt!: Date;
}

export class IntegrationCreatedResponse extends IntegrationResponse {
  @ApiProperty({ description: 'Shown once only. Never logged.' })
  secret!: string;
}

export class RotateIntegrationSecretResponse extends IntegrationCreatedResponse {}
