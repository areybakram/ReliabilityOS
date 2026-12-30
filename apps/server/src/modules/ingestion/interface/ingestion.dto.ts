import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import { IsInt, IsOptional, IsString, Max, Min } from 'class-validator';

export class IngestAcceptedDto {
  @ApiProperty()
  accepted!: boolean;

  @ApiProperty({ format: 'uuid' })
  eventId!: string;

  @ApiProperty()
  duplicate!: boolean;
}

export class ReplayAcceptedDto {
  @ApiProperty()
  accepted!: boolean;

  @ApiProperty({ format: 'uuid' })
  rawEventId!: string;
}

export class DeadLetterItemDto {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty({ format: 'uuid' })
  integrationId!: string;

  @ApiProperty()
  provider!: string;

  @ApiProperty({ type: String, format: 'date-time' })
  receivedAt!: Date;

  @ApiProperty()
  attempts!: number;

  @ApiProperty({ type: String, nullable: true })
  lastError!: string | null;

  @ApiProperty({ type: String, nullable: true })
  deadLetteredAt!: string | null;
}

export class DeadLetterPageDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ type: [DeadLetterItemDto] })
  items!: DeadLetterItemDto[];

  @ApiProperty({ type: String, nullable: true })
  nextCursor!: string | null;

  @ApiProperty()
  hasMore!: boolean;
}

export class DeadLetterQueryDto {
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
