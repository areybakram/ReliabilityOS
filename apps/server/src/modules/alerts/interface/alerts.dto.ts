import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import { IsInt, IsOptional, IsString, Max, Min } from 'class-validator';

import { severities } from '../../../platform/domain/severity';

export class LinkedAlertDto {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  provider!: string;

  @ApiProperty()
  title!: string;

  @ApiProperty({ enum: ['firing', 'resolved'] })
  status!: 'firing' | 'resolved';

  @ApiProperty({ enum: severities })
  severity!: string;

  @ApiProperty()
  count!: number;

  @ApiProperty({ type: String, format: 'date-time' })
  firstAt!: Date;

  @ApiProperty({ type: String, format: 'date-time' })
  lastAt!: Date;
}

export class TimePointDto {
  @ApiProperty({ type: String, format: 'date-time' })
  at!: Date;

  @ApiProperty()
  count!: number;
}

export class TimeSeriesDto {
  @ApiProperty({ type: String, format: 'date-time' })
  from!: Date;

  @ApiProperty({ type: String, format: 'date-time' })
  to!: Date;

  @ApiProperty()
  intervalSeconds!: number;

  @ApiProperty()
  total!: number;

  @ApiProperty({ type: [TimePointDto] })
  points!: TimePointDto[];
}

export class AlertDetailDto extends LinkedAlertDto {
  @ApiProperty({ type: String, nullable: true })
  externalId!: string | null;

  @ApiProperty()
  description!: string;

  @ApiProperty({ type: String, nullable: true })
  serviceKey!: string | null;

  @ApiProperty({ type: String, nullable: true })
  environment!: string | null;

  @ApiProperty({ type: Object, additionalProperties: { type: 'string' } })
  labels!: Record<string, string>;

  @ApiProperty({ type: String, nullable: true })
  sourceUrl!: string | null;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  startedAt!: Date | null;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  endedAt!: Date | null;

  @ApiProperty({ type: TimeSeriesDto })
  occurrences!: TimeSeriesDto;
}

export class AlertPageDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ type: [LinkedAlertDto] })
  items!: LinkedAlertDto[];

  @ApiProperty({ type: String, nullable: true })
  nextCursor!: string | null;

  @ApiProperty()
  hasMore!: boolean;
}

export class AlertListQueryDto {
  @ApiPropertyOptional()
  @IsOptional()
  @IsString()
  cursor?: string;

  @ApiPropertyOptional({ minimum: 1, maximum: 100 })
  @IsOptional()
  @Type(() => Number)
  @IsInt()
  @Min(1)
  @Max(100)
  limit?: number;
}

export class AlertSeriesQueryDto {
  @ApiPropertyOptional({ type: String, format: 'date-time' })
  @IsOptional()
  @IsString()
  from?: string;

  @ApiPropertyOptional({ type: String, format: 'date-time' })
  @IsOptional()
  @IsString()
  to?: string;
}
