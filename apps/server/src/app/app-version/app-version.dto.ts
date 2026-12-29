import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import { IsEnum, IsInt, IsOptional, IsString, Matches, Min } from 'class-validator';

export enum Platform {
  Android = 'android',
  Ios = 'ios',
}

export class AppVersionQuery {
  @ApiProperty({
    enum: Platform,
    enumName: 'Platform',
    description: 'Client platform.',
  })
  @IsEnum(Platform)
  platform!: Platform;

  @ApiProperty({
    example: '1.4.0',
    description: 'Semantic app version.',
    pattern: '^[0-9]+\\.[0-9]+\\.[0-9]+([+-][A-Za-z0-9.-]+)?$',
  })
  @IsString()
  @Matches(/^[0-9]+\.[0-9]+\.[0-9]+([+-][A-Za-z0-9.-]+)?$/)
  version!: string;

  @ApiPropertyOptional({
    type: 'integer',
    minimum: 1,
    description: 'Platform build number when known.',
  })
  @IsOptional()
  @Type(() => Number)
  @IsInt()
  @Min(1)
  build?: number;
}

export class AppVersionPolicy {
  @ApiProperty({ format: 'date-time' })
  serverNow!: string;

  @ApiProperty({ enum: Platform, enumName: 'Platform' })
  platform!: Platform;

  @ApiProperty({ example: '1.0.0' })
  minimumVersion!: string;

  @ApiProperty({ type: 'integer', minimum: 1, example: 1 })
  minimumBuild!: number;

  @ApiPropertyOptional({ example: '1.2.0' })
  recommendedVersion?: string;

  @ApiProperty({ format: 'uri' })
  updateUrl!: string;

  @ApiProperty({ type: String, nullable: true, format: 'uri' })
  webConsoleUrl!: string | null;
}
