import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';

export class ErrorResponse {
  @ApiProperty({
    description: 'Stable machine code. Clients must tolerate unknown codes.',
    example: 'validation_error',
  })
  code!: string;

  @ApiProperty({
    description: 'Safe non-localised developer message. Not for direct display.',
  })
  message!: string;

  @ApiPropertyOptional({
    description: 'Optional structured context.',
    type: 'object',
    additionalProperties: true,
  })
  details?: Record<string, unknown>;

  @ApiProperty()
  requestId!: string;
}
