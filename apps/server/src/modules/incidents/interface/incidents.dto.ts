import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { Transform, Type } from 'class-transformer';
import {
  IsArray,
  IsBoolean,
  IsIn,
  IsInt,
  IsOptional,
  IsString,
  IsUUID,
  Max,
  MaxLength,
  Min,
  MinLength,
} from 'class-validator';

import { severities, type Severity } from '../../../platform/domain/severity';

export const incidentStatuses = ['triggered', 'investigating', 'monitoring', 'resolved'] as const;
export const responderRoles = ['commander', 'responder', 'communicator'] as const;

export type IncidentStatusDto = (typeof incidentStatuses)[number];
export type ResponderRoleDto = (typeof responderRoles)[number];

function stringArray(value: unknown): string[] | undefined {
  if (value === undefined || value === null) {
    return undefined;
  }
  if (Array.isArray(value)) {
    return (value as unknown[])
      .filter(
        (item): item is string | number => typeof item === 'string' || typeof item === 'number',
      )
      .map((item) => (typeof item === 'string' ? item : item.toString()));
  }
  if (typeof value === 'string') {
    return value
      .split(',')
      .map((item) => item.trim())
      .filter((item) => item.length > 0);
  }
  return [];
}

function booleanQuery(value: unknown): boolean | undefined {
  if (value === undefined || value === null || value === '') {
    return undefined;
  }
  if (typeof value === 'boolean') {
    return value;
  }
  if (value === 'true' || value === '1') {
    return true;
  }
  if (value === 'false' || value === '0') {
    return false;
  }
  return value as boolean;
}

export class IdNameDto {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  name!: string;
}

export class UserRefDto {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  fullName!: string;

  @ApiPropertyOptional({ format: 'email' })
  email?: string;
}

export class IncidentTargetClockDto {
  @ApiProperty()
  targetSeconds!: number;

  @ApiProperty({ type: String, format: 'date-time' })
  deadlineAt!: Date;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  completedAt!: Date | null;

  @ApiProperty({ type: Boolean, nullable: true })
  met!: boolean | null;
}

export class IncidentSummaryDto {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  number!: number;

  @ApiProperty()
  title!: string;

  @ApiProperty({ enum: incidentStatuses })
  status!: IncidentStatusDto;

  @ApiProperty({ enum: severities })
  severity!: Severity;

  @ApiProperty()
  version!: number;

  @ApiProperty({ type: IdNameDto })
  service!: IdNameDto;

  @ApiProperty({ type: IdNameDto })
  client!: IdNameDto;

  @ApiProperty()
  environment!: string;

  @ApiProperty({ type: String, format: 'date-time' })
  createdAt!: Date;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  acknowledgedAt!: Date | null;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  resolvedAt!: Date | null;

  @ApiProperty({ type: UserRefDto, nullable: true })
  assignee!: UserRefDto | null;

  @ApiProperty({ type: UserRefDto, nullable: true })
  acknowledgedBy!: UserRefDto | null;
}

export class IncidentDetailDto extends IncidentSummaryDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty()
  description!: string;

  @ApiProperty({ type: String, enum: ['user', 'system', 'alert'] })
  createdByType!: 'user' | 'system' | 'alert';

  @ApiProperty({ type: UserRefDto, nullable: true })
  createdBy!: UserRefDto | null;

  @ApiProperty({ type: UserRefDto, nullable: true })
  commander!: UserRefDto | null;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  mitigatedAt!: Date | null;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  reopenedAt!: Date | null;

  @ApiProperty({ type: IncidentTargetClockDto })
  ackTarget!: IncidentTargetClockDto;

  @ApiProperty({ type: IncidentTargetClockDto })
  resolveTarget!: IncidentTargetClockDto;
}

export class IncidentPageDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ type: [IncidentSummaryDto] })
  items!: IncidentSummaryDto[];

  @ApiProperty({ type: String, nullable: true })
  nextCursor!: string | null;

  @ApiProperty()
  hasMore!: boolean;
}

export class CreateIncidentRequest {
  @ApiProperty({ minLength: 3, maxLength: 160 })
  @IsString()
  @MinLength(3)
  @MaxLength(160)
  title!: string;

  @ApiProperty({ format: 'uuid' })
  @IsUUID()
  serviceId!: string;

  @ApiProperty({ enum: severities })
  @IsIn(severities)
  severity!: Severity;

  @ApiProperty({ minLength: 1, maxLength: 8000 })
  @IsString()
  @MinLength(1)
  @MaxLength(8000)
  description!: string;

  @ApiProperty()
  @IsBoolean()
  pageOnCall!: boolean;
}

export class AssignRequest {
  @ApiProperty({ format: 'uuid' })
  @IsUUID()
  assigneeUserId!: string;
}

export class ChangeSeverityRequest {
  @ApiProperty({ enum: severities })
  @IsIn(severities)
  severity!: Severity;
}

export class AddNoteRequest {
  @ApiProperty({ minLength: 1, maxLength: 4000 })
  @IsString()
  @MinLength(1)
  @MaxLength(4000)
  body!: string;
}

export class NoteOnlyRequest {
  @ApiPropertyOptional({ maxLength: 2000 })
  @IsOptional()
  @IsString()
  @MaxLength(2000)
  note?: string;
}

export class MergeRequest {
  @ApiProperty({ format: 'uuid' })
  @IsUUID()
  duplicateIncidentId!: string;
}

export class IncidentActionStateDto {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  number!: number;

  @ApiProperty()
  title!: string;

  @ApiProperty({ enum: incidentStatuses })
  status!: IncidentStatusDto;

  @ApiProperty({ enum: severities })
  severity!: Severity;

  @ApiProperty()
  version!: number;

  @ApiProperty({ type: UserRefDto, nullable: true })
  assignee!: UserRefDto | null;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  acknowledgedAt!: Date | null;

  @ApiProperty({ type: UserRefDto, nullable: true })
  acknowledgedBy!: UserRefDto | null;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  mitigatedAt!: Date | null;

  @ApiProperty({ type: String, nullable: true, format: 'date-time' })
  resolvedAt!: Date | null;

  @ApiProperty({ type: String, format: 'date-time' })
  updatedAt!: Date;

  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;
}

export class TimelineActorDto {
  @ApiProperty({ enum: ['user', 'system', 'provider'] })
  type!: 'user' | 'system' | 'provider';

  @ApiProperty({ type: UserRefDto, nullable: true })
  user!: UserRefDto | null;
}

export class TimelineEventDto {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  seq!: number;

  @ApiProperty({
    enum: [
      'created',
      'alert_added',
      'acknowledged',
      'assigned',
      'severity_changed',
      'state_changed',
      'note',
      'resolved',
      'reopened',
      'merged',
    ],
  })
  type!: string;

  @ApiProperty({ type: String, format: 'date-time' })
  createdAt!: Date;

  @ApiProperty({ type: TimelineActorDto })
  actor!: TimelineActorDto;

  @ApiProperty({ type: String, nullable: true })
  note!: string | null;

  @ApiProperty({ enum: incidentStatuses, nullable: true })
  fromStatus!: IncidentStatusDto | null;

  @ApiProperty({ enum: incidentStatuses, nullable: true })
  toStatus!: IncidentStatusDto | null;

  @ApiProperty({ enum: severities, nullable: true })
  fromSeverity!: Severity | null;

  @ApiProperty({ enum: severities, nullable: true })
  toSeverity!: Severity | null;

  @ApiProperty({ type: UserRefDto, nullable: true })
  targetUser!: UserRefDto | null;

  @ApiProperty({ type: String, nullable: true, format: 'uuid' })
  referenceEventId!: string | null;

  @ApiProperty({ type: String, nullable: true, format: 'uuid' })
  mergedIncidentId!: string | null;
}

export class TimelinePageDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ type: [TimelineEventDto] })
  items!: TimelineEventDto[];

  @ApiProperty({ type: String, nullable: true })
  nextCursor!: string | null;

  @ApiProperty()
  hasMore!: boolean;
}

export class IncidentMutationResultDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ type: IncidentActionStateDto })
  incident!: IncidentActionStateDto;

  @ApiProperty({ type: TimelineEventDto, nullable: true })
  timelineEvent!: TimelineEventDto | null;
}

export class MergeResultDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ type: IncidentActionStateDto })
  survivingIncident!: IncidentActionStateDto;

  @ApiProperty({ format: 'uuid' })
  mergedIncidentId!: string;

  @ApiProperty()
  mergedIncidentNumber!: number;
}

export class IncidentFilterOptionsDto {
  @ApiProperty({ type: [IdNameDto] })
  clients!: IdNameDto[];

  @ApiProperty({ type: [Object] })
  services!: { id: string; name: string; clientId: string }[];
}

export class IncidentResponderDto {
  @ApiProperty({ type: UserRefDto })
  user!: UserRefDto;

  @ApiProperty({ enum: responderRoles })
  role!: ResponderRoleDto;

  @ApiProperty({ type: String, format: 'date-time' })
  joinedAt!: Date;
}

export class RespondersViewDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty()
  incidentVersion!: number;

  @ApiProperty({ type: [IncidentResponderDto] })
  items!: IncidentResponderDto[];
}

export class ResponderUpsertRequest {
  @ApiProperty({ enum: responderRoles })
  @IsIn(responderRoles)
  role!: ResponderRoleDto;
}

export class IncidentListQueryDto {
  @ApiPropertyOptional({ type: [String], enum: incidentStatuses })
  @IsOptional()
  @Transform(({ value }) => stringArray(value))
  @IsArray()
  @IsIn(incidentStatuses, { each: true })
  status?: IncidentStatusDto[];

  @ApiPropertyOptional({ type: [String], enum: severities })
  @IsOptional()
  @Transform(({ value }) => stringArray(value))
  @IsArray()
  @IsIn(severities, { each: true })
  severity?: Severity[];

  @ApiPropertyOptional({ format: 'uuid' })
  @IsOptional()
  @IsUUID()
  serviceId?: string;

  @ApiPropertyOptional({ format: 'uuid' })
  @IsOptional()
  @IsUUID()
  clientId?: string;

  @ApiPropertyOptional({ maxLength: 120 })
  @IsOptional()
  @IsString()
  @MaxLength(120)
  q?: string;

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

export class TimelineQueryDto {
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

export class ServiceListQueryDto {
  @ApiPropertyOptional({ maxLength: 100 })
  @IsOptional()
  @IsString()
  @MaxLength(100)
  q?: string;

  @ApiPropertyOptional({ format: 'uuid' })
  @IsOptional()
  @IsUUID()
  clientId?: string;

  @ApiPropertyOptional()
  @IsOptional()
  @Transform(({ value }) => booleanQuery(value))
  @IsBoolean()
  openIncident?: boolean;

  @ApiPropertyOptional()
  @IsOptional()
  @Transform(({ value }) => booleanQuery(value))
  @IsBoolean()
  critical?: boolean;

  @ApiPropertyOptional()
  @IsOptional()
  @Transform(({ value }) => booleanQuery(value))
  @IsBoolean()
  archived?: boolean;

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

export class OpenIncidentRefDto {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  number!: number;

  @ApiProperty({ enum: severities })
  severity!: Severity;

  @ApiProperty({ enum: incidentStatuses })
  status!: IncidentStatusDto;
}

export class ServiceSummaryDto {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  name!: string;

  @ApiProperty({ type: IdNameDto })
  client!: IdNameDto;

  @ApiProperty()
  criticality!: string;

  @ApiProperty()
  environment!: string;

  @ApiProperty({ type: OpenIncidentRefDto, nullable: true })
  openIncident!: OpenIncidentRefDto | null;
}

export class SeverityCountsDto {
  @ApiProperty()
  SEV1!: number;

  @ApiProperty()
  SEV2!: number;

  @ApiProperty()
  SEV3!: number;

  @ApiProperty()
  SEV4!: number;
}

export class ServiceListResponseDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ type: Object })
  summary!: {
    totalServices: number;
    clientCount: number;
    noOpenIncident: number;
    openBySeverity: SeverityCountsDto;
  };

  @ApiProperty({ type: [ServiceSummaryDto] })
  items!: ServiceSummaryDto[];

  @ApiProperty({ type: String, nullable: true })
  nextCursor!: string | null;

  @ApiProperty()
  hasMore!: boolean;
}

export class ServiceLinksDto {
  @ApiProperty({ type: String, nullable: true })
  repository!: string | null;

  @ApiProperty({ type: String, nullable: true })
  dashboard!: string | null;

  @ApiProperty({ type: String, nullable: true })
  runbook!: string | null;
}

export class ServiceDependencyDto {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  name!: string;

  @ApiProperty({ enum: ['depends_on', 'depended_by'] })
  direction!: 'depends_on' | 'depended_by';
}

export class ServiceDetailDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  name!: string;

  @ApiProperty({ type: String, nullable: true })
  description!: string | null;

  @ApiProperty({ type: IdNameDto })
  client!: IdNameDto;

  @ApiProperty({ type: IdNameDto })
  project!: IdNameDto;

  @ApiProperty({ type: String, nullable: true })
  ownerTeam!: string | null;

  @ApiProperty()
  criticality!: string;

  @ApiProperty()
  environment!: string;

  @ApiProperty({ type: ServiceLinksDto })
  links!: ServiceLinksDto;

  @ApiProperty({ type: IdNameDto, nullable: true })
  escalationPolicy!: IdNameDto | null;

  @ApiProperty({ type: [ServiceDependencyDto] })
  dependencies!: ServiceDependencyDto[];

  @ApiProperty({ type: [IncidentSummaryDto] })
  openIncidents!: IncidentSummaryDto[];
}

export class ClientTargetDto {
  @ApiProperty({ enum: severities })
  severity!: Severity;

  @ApiProperty()
  ackMinutes!: number;

  @ApiProperty()
  resolveMinutes!: number;
}

export class ClientMonthCountDto {
  @ApiProperty()
  month!: string;

  @ApiProperty()
  count!: number;
}

export class ClientTargetsMetDto {
  @ApiProperty({ type: String, format: 'date-time' })
  periodStart!: Date;

  @ApiProperty({ type: String, format: 'date-time' })
  periodEnd!: Date;

  @ApiProperty()
  met!: number;

  @ApiProperty()
  total!: number;

  @ApiProperty()
  percent!: number;
}

export class ClientDetailDto {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  name!: string;

  @ApiProperty()
  projectCount!: number;

  @ApiProperty()
  serviceCount!: number;

  @ApiProperty({ type: [ClientTargetDto] })
  targets!: ClientTargetDto[];

  @ApiProperty({ type: ClientTargetsMetDto })
  targetsMet!: ClientTargetsMetDto;

  @ApiProperty({ type: [ClientMonthCountDto] })
  incidentsByMonth!: ClientMonthCountDto[];

  @ApiProperty({ type: Object, nullable: true })
  report!: Record<string, unknown> | null;
}
