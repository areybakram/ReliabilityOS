import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import {
  IsEmail,
  IsEnum,
  IsOptional,
  IsString,
  IsUUID,
  Matches,
  MaxLength,
  MinLength,
  ValidateNested,
} from 'class-validator';

export enum DevicePlatform {
  Android = 'android',
  Ios = 'ios',
}

export enum MfaMethod {
  Totp = 'totp',
  RecoveryCode = 'recovery_code',
}

export enum OrgRole {
  Owner = 'owner',
  Admin = 'admin',
  Responder = 'responder',
  Observer = 'observer',
}

export class DeviceContext {
  @ApiProperty({ format: 'uuid' })
  @IsUUID()
  installationId!: string;

  @ApiProperty({ enum: DevicePlatform, enumName: 'DevicePlatform' })
  @IsEnum(DevicePlatform)
  platform!: DevicePlatform;

  @ApiPropertyOptional({ maxLength: 100 })
  @IsOptional()
  @IsString()
  @MaxLength(100)
  deviceName?: string;

  @ApiPropertyOptional({ maxLength: 50 })
  @IsOptional()
  @IsString()
  @MaxLength(50)
  osVersion?: string;

  @ApiProperty({ maxLength: 40 })
  @IsString()
  @MaxLength(40)
  appVersion!: string;

  @ApiPropertyOptional({ maxLength: 35 })
  @IsOptional()
  @IsString()
  @MaxLength(35)
  locale?: string;

  @ApiPropertyOptional({ maxLength: 64 })
  @IsOptional()
  @IsString()
  @MaxLength(64)
  timeZone?: string;
}

export class RegisterRequest {
  @ApiProperty({ format: 'email' })
  @IsEmail()
  email!: string;

  @ApiProperty({ minLength: 12, maxLength: 512 })
  @IsString()
  @MinLength(12)
  @MaxLength(512)
  password!: string;

  @ApiProperty({ minLength: 1, maxLength: 120 })
  @IsString()
  @MinLength(1)
  @MaxLength(120)
  fullName!: string;

  @ApiProperty({ minLength: 1, maxLength: 160 })
  @IsString()
  @MinLength(1)
  @MaxLength(160)
  organizationName!: string;

  @ApiProperty({ type: DeviceContext })
  @ValidateNested()
  @Type(() => DeviceContext)
  device!: DeviceContext;
}

export class LoginRequest {
  @ApiProperty({ format: 'email' })
  @IsEmail()
  email!: string;

  @ApiProperty({ minLength: 1, maxLength: 512 })
  @IsString()
  @MinLength(1)
  @MaxLength(512)
  password!: string;

  @ApiProperty({ type: DeviceContext })
  @ValidateNested()
  @Type(() => DeviceContext)
  device!: DeviceContext;
}

export class User {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty()
  fullName!: string;

  @ApiProperty()
  email!: string;

  @ApiProperty({ type: String, nullable: true })
  phoneE164!: string | null;

  @ApiProperty()
  phoneVerified!: boolean;

  @ApiProperty()
  mfaEnabled!: boolean;

  @ApiProperty({ type: String, format: 'date-time' })
  createdAt!: Date;
}

export class OrganizationMembership {
  @ApiProperty({ format: 'uuid' })
  organizationId!: string;

  @ApiProperty()
  name!: string;

  @ApiProperty({ enum: ['owner', 'admin', 'responder', 'observer'] })
  role!: 'owner' | 'admin' | 'responder' | 'observer';

  @ApiProperty({ enum: ['active', 'suspended'] })
  status!: 'active' | 'suspended';

  @ApiProperty({ type: [String] })
  permissions!: string[];
}

export class AuthSession {
  @ApiProperty({ enum: ['authenticated'] })
  status!: 'authenticated';

  @ApiProperty()
  accessToken!: string;

  @ApiProperty({ type: String, format: 'date-time' })
  accessTokenExpiresAt!: Date;

  @ApiProperty()
  refreshToken!: string;

  @ApiProperty({ type: String, format: 'date-time' })
  refreshTokenExpiresAt!: Date;

  @ApiProperty({ type: User })
  user!: User;

  @ApiProperty({ type: [OrganizationMembership] })
  organizations!: OrganizationMembership[];

  @ApiProperty({ type: String, nullable: true, format: 'uuid' })
  activeOrganizationId!: string | null;
}

export class LoginResult {
  @ApiProperty({ enum: ['authenticated', 'mfa_required'] })
  status!: 'authenticated' | 'mfa_required';

  @ApiPropertyOptional()
  accessToken?: string;

  @ApiPropertyOptional({ type: String, format: 'date-time' })
  accessTokenExpiresAt?: Date;

  @ApiPropertyOptional()
  refreshToken?: string;

  @ApiPropertyOptional({ type: String, format: 'date-time' })
  refreshTokenExpiresAt?: Date;

  @ApiPropertyOptional({ type: User })
  user?: User;

  @ApiPropertyOptional({ type: [OrganizationMembership] })
  organizations?: OrganizationMembership[];

  @ApiPropertyOptional({ type: String, nullable: true, format: 'uuid' })
  activeOrganizationId?: string | null;

  @ApiPropertyOptional()
  challengeToken?: string;

  @ApiPropertyOptional({ type: String, format: 'date-time' })
  challengeExpiresAt?: Date;

  @ApiPropertyOptional({ enum: MfaMethod, isArray: true })
  mfaMethods?: MfaMethod[];
}

export class MfaVerifyRequest {
  @ApiProperty()
  @IsString()
  challengeToken!: string;

  @ApiProperty({ pattern: '^[0-9]{6}$' })
  @IsString()
  @Matches(/^[0-9]{6}$/)
  code!: string;
}

export class MfaRecoveryRequest {
  @ApiProperty()
  @IsString()
  challengeToken!: string;

  @ApiProperty({ minLength: 8, maxLength: 64 })
  @IsString()
  @MinLength(8)
  @MaxLength(64)
  recoveryCode!: string;
}

export class RefreshRequest {
  @ApiProperty()
  @IsString()
  refreshToken!: string;
}

export class TokenPair {
  @ApiProperty()
  accessToken!: string;

  @ApiProperty({ type: String, format: 'date-time' })
  accessTokenExpiresAt!: Date;

  @ApiProperty()
  refreshToken!: string;

  @ApiProperty({ type: String, format: 'date-time' })
  refreshTokenExpiresAt!: Date;
}

export class LogoutRequest {
  @ApiProperty()
  @IsString()
  refreshToken!: string;
}

export class TotpSetup {
  @ApiProperty({ format: 'uuid' })
  setupId!: string;

  @ApiProperty()
  manualEntryKey!: string;

  @ApiProperty()
  otpauthUri!: string;

  @ApiProperty({ type: String, format: 'date-time' })
  expiresAt!: Date;
}

export class TotpEnableRequest {
  @ApiProperty({ format: 'uuid' })
  @IsUUID()
  setupId!: string;

  @ApiProperty({ pattern: '^[0-9]{6}$' })
  @IsString()
  @Matches(/^[0-9]{6}$/)
  code!: string;
}

export class RecoveryCodeSet {
  @ApiProperty({ type: [String] })
  codes!: string[];

  @ApiProperty({ type: String, format: 'date-time' })
  generatedAt!: Date;
}

export class MfaEnableResponse {
  @ApiProperty({ type: String, format: 'date-time' })
  enabledAt!: Date;

  @ApiProperty({ type: RecoveryCodeSet })
  recoveryCodes!: RecoveryCodeSet;
}

export class RegenerateRecoveryCodesRequest {
  @ApiProperty()
  @IsString()
  password!: string;

  @ApiProperty({ pattern: '^[0-9]{6}$' })
  @IsString()
  @Matches(/^[0-9]{6}$/)
  totpCode!: string;
}

export class MeResponse {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ type: User })
  user!: User;

  @ApiProperty({ type: [OrganizationMembership] })
  organizations!: OrganizationMembership[];
}

export class SessionInfo {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty({ enum: ['mobile', 'web'] })
  kind!: 'mobile' | 'web';

  @ApiProperty({ type: String, nullable: true })
  deviceName!: string | null;

  @ApiProperty({ enum: DevicePlatform, enumName: 'DevicePlatform' })
  platform!: DevicePlatform;

  @ApiProperty({ type: String, nullable: true })
  locationLabel!: string | null;

  @ApiProperty()
  current!: boolean;

  @ApiProperty({ type: String, format: 'date-time' })
  createdAt!: Date;

  @ApiProperty({ type: String, format: 'date-time' })
  lastSeenAt!: Date;
}

export class SessionList {
  @ApiProperty({ type: String, format: 'date-time' })
  serverNow!: Date;

  @ApiProperty({ type: [SessionInfo] })
  items!: SessionInfo[];
}

export class RevokeOthersResponse {
  @ApiProperty({ minimum: 0 })
  revokedCount!: number;
}

export class ForgotPasswordRequest {
  @ApiProperty({ format: 'email' })
  @IsEmail()
  email!: string;
}

export class ResetPasswordRequest {
  @ApiProperty({ minLength: 20, maxLength: 256 })
  @IsString()
  @MinLength(20)
  @MaxLength(256)
  token!: string;

  @ApiProperty({ minLength: 12, maxLength: 512 })
  @IsString()
  @MinLength(12)
  @MaxLength(512)
  newPassword!: string;
}

export class CreateInvitationRequest {
  @ApiProperty({ format: 'email' })
  @IsEmail()
  email!: string;

  @ApiProperty({ enum: OrgRole, enumName: 'OrgRole' })
  @IsEnum(OrgRole)
  role!: OrgRole;
}

export class InvitationSummary {
  @ApiProperty({ format: 'uuid' })
  id!: string;

  @ApiProperty({ format: 'email' })
  email!: string;

  @ApiProperty({ enum: OrgRole, enumName: 'OrgRole' })
  role!: OrgRole;

  @ApiProperty({ enum: ['pending'] })
  status!: 'pending';

  @ApiProperty({ type: String, format: 'date-time' })
  expiresAt!: Date;

  @ApiProperty({ type: String, format: 'date-time' })
  createdAt!: Date;
}

export class InvitationPreview {
  @ApiProperty()
  organizationName!: string;

  @ApiProperty()
  inviterName!: string;

  @ApiProperty({ format: 'email' })
  email!: string;

  @ApiProperty({ enum: OrgRole, enumName: 'OrgRole' })
  role!: OrgRole;

  @ApiProperty({ type: String, format: 'date-time' })
  expiresAt!: Date;
}

export class AcceptInvitationRequest {
  @ApiProperty({ minLength: 1, maxLength: 120 })
  @IsString()
  @MinLength(1)
  @MaxLength(120)
  fullName!: string;

  @ApiProperty({ minLength: 12, maxLength: 512 })
  @IsString()
  @MinLength(12)
  @MaxLength(512)
  password!: string;

  @ApiProperty({ type: DeviceContext })
  @ValidateNested()
  @Type(() => DeviceContext)
  device!: DeviceContext;
}
