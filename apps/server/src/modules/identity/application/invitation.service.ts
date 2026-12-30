import {
  ConflictException,
  ForbiddenException,
  GoneException,
  Inject,
  Injectable,
  NotFoundException,
  UnauthorizedException,
} from '@nestjs/common';
import { v7 as uuidv7 } from 'uuid';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { APP_CONFIG, type AppConfig } from '../../../platform/config/config';
import { DatabaseService } from '../../../platform/database/database.service';
import { OutboxService } from '../../../platform/outbox/outbox.service';
import { EMAIL_SEND_TOPIC } from '../../../platform/outbox/outbox';
import { AuditService } from '../../audit/application/audit.service';
import { TenancyService } from '../../tenancy/application/tenancy.service';
import type { OrganizationMembership } from '../../tenancy/domain/membership';
import * as dto from '../interface/auth.dto';
import { buildAuthLink, buildInvitationEmail } from './auth-email-templates';
import type { AuthContext } from './auth-context';
import { AuthService } from './auth.service';
import { AuthRepository } from '../infrastructure/auth.repository';
import { InvitationRepository } from '../infrastructure/invitation.repository';
import { PasswordHasher } from '../infrastructure/password-hasher';
import { TokenService } from '../infrastructure/token.service';

function normalizeEmail(email: string): string {
  return email.trim().toLowerCase();
}

function toOrgRole(role: string): dto.OrgRole {
  switch (role) {
    case 'owner':
      return dto.OrgRole.Owner;
    case 'admin':
      return dto.OrgRole.Admin;
    case 'responder':
      return dto.OrgRole.Responder;
    case 'observer':
      return dto.OrgRole.Observer;
    default:
      throw new Error(`Unknown organisation role: ${role}`);
  }
}

@Injectable()
export class InvitationService {
  constructor(
    @Inject(APP_CLOCK) private readonly clock: Clock,
    @Inject(APP_CONFIG) private readonly config: AppConfig,
    private readonly database: DatabaseService,
    private readonly tenancy: TenancyService,
    private readonly authService: AuthService,
    private readonly authRepository: AuthRepository,
    private readonly invitations: InvitationRepository,
    private readonly passwords: PasswordHasher,
    private readonly tokens: TokenService,
    private readonly outbox: OutboxService,
    private readonly audit: AuditService,
  ) {}

  async create(
    auth: AuthContext,
    orgId: string,
    input: dto.CreateInvitationRequest,
    ip: string | null = null,
  ): Promise<dto.InvitationSummary> {
    const membership = await this.requireMember(orgId, auth.userId, 'org.manage_members');
    if (input.role === dto.OrgRole.Owner && membership.role !== 'owner') {
      throw new ForbiddenException({
        code: 'forbidden',
        message: 'Only owners can grant owner access',
      });
    }

    const email = normalizeEmail(input.email);
    const inviter = await this.authRepository.findUserById(auth.userId);
    if (inviter === null) {
      throw new UnauthorizedException({
        code: 'unauthenticated',
        message: 'Authentication required',
      });
    }

    const existingUser = await this.authRepository.findUserByEmail(email);
    if (existingUser !== null) {
      const existingMembership = await this.tenancy.getMembershipForUser(orgId, existingUser.id);
      if (existingMembership !== null) {
        throw new ConflictException({
          code: 'already_member',
          message: 'That email already belongs to a member',
        });
      }
    }

    const now = this.clock.now();
    const invitationId = uuidv7();
    const generated = this.tokens.generateOpaqueToken('inv');
    const expiresAt = new Date(now.getTime() + this.config.auth.invitationTtlHours * 3600 * 1000);
    const link = buildAuthLink(this.config.auth.invitationLinkBaseUrl, generated.token);
    const emailPayload = buildInvitationEmail({
      to: email,
      organizationName: membership.name,
      inviterName: inviter.fullName,
      role: input.role,
      link,
      expiresAt,
    });

    try {
      await this.database.withOrgContext(orgId, auth.userId, async (client) => {
        const pending = await this.invitations.findPendingByEmail(client, orgId, email);
        if (pending !== null) {
          throw new ConflictException({
            code: 'invitation_exists',
            message: 'A pending invitation already exists for that email',
          });
        }
        await this.invitations.insertInvitation(client, {
          id: invitationId,
          orgId,
          email,
          role: input.role,
          tokenHash: generated.hash,
          invitedByUserId: auth.userId,
          expiresAt,
          createdAt: now,
        });
        await this.outbox.enqueue(client, {
          topic: EMAIL_SEND_TOPIC,
          orgId,
          payload: { ...emailPayload },
        });
        await this.audit.record(
          {
            orgId,
            actorUserId: auth.userId,
            action: 'invitation.created',
            targetType: 'invitation',
            targetId: invitationId,
            ip,
            data: { role: input.role, email },
          },
          client,
        );
      });
    } catch (error) {
      if (this.isUniqueViolation(error)) {
        throw new ConflictException({
          code: 'invitation_exists',
          message: 'A pending invitation already exists for that email',
        });
      }
      throw error;
    }

    return {
      id: invitationId,
      email,
      role: input.role,
      status: 'pending',
      expiresAt,
      createdAt: now,
    };
  }

  async preview(token: string): Promise<dto.InvitationPreview> {
    if (token.length < 20 || token.length > 256) {
      throw new NotFoundException({
        code: 'invitation_not_found',
        message: 'Invitation not found',
      });
    }
    const record = await this.invitations.previewByTokenHash(this.tokens.hashOpaqueToken(token));
    if (record === null) {
      throw new NotFoundException({
        code: 'invitation_not_found',
        message: 'Invitation not found',
      });
    }
    this.assertUsable(record.expiresAt, record.acceptedAt, record.revokedAt);
    return {
      organizationName: record.organizationName,
      inviterName: record.inviterName,
      email: record.email,
      role: toOrgRole(record.role),
      expiresAt: record.expiresAt,
    };
  }

  async accept(
    token: string,
    input: dto.AcceptInvitationRequest,
    ip: string | null = null,
  ): Promise<dto.AuthSession> {
    if (token.length < 20 || token.length > 256) {
      throw new NotFoundException({
        code: 'invitation_not_found',
        message: 'Invitation not found',
      });
    }
    const tokenHash = this.tokens.hashOpaqueToken(token);
    const previewRecord = await this.invitations.previewByTokenHash(tokenHash);
    if (previewRecord === null) {
      throw new NotFoundException({
        code: 'invitation_not_found',
        message: 'Invitation not found',
      });
    }
    this.assertUsable(previewRecord.expiresAt, previewRecord.acceptedAt, previewRecord.revokedAt);

    const email = normalizeEmail(previewRecord.email);
    const existingUser = await this.authRepository.findUserByEmail(email);
    if (existingUser !== null) {
      const matches = await this.passwords.verify(existingUser.passwordHash, input.password);
      if (!matches) {
        throw new UnauthorizedException({
          code: 'invalid_credentials',
          message: 'Invalid email or password',
        });
      }
      const membership = await this.tenancy.getMembershipForUser(
        previewRecord.organizationId,
        existingUser.id,
      );
      if (membership !== null) {
        throw new ConflictException({
          code: 'already_member',
          message: 'That email already belongs to a member',
        });
      }
    }

    const now = this.clock.now();
    const userId = existingUser?.id ?? uuidv7();
    const passwordHash = existingUser === null ? await this.passwords.hash(input.password) : null;
    const fullName = input.fullName.trim();
    let acceptedOrganizationId = previewRecord.organizationId;

    try {
      await this.database.withTransaction(async (client) => {
        const locked = await this.invitations.lockForAccept(client, tokenHash);
        if (locked === null) {
          throw new NotFoundException({
            code: 'invitation_not_found',
            message: 'Invitation not found',
          });
        }
        this.assertUsable(locked.expiresAt, locked.acceptedAt, locked.revokedAt);
        acceptedOrganizationId = locked.organizationId;

        if (existingUser === null && passwordHash !== null) {
          await this.authRepository.insertUser(client, {
            id: userId,
            email,
            fullName,
            passwordHash,
            createdAt: now,
          });
        }
        await this.tenancy.addMember(client, locked.organizationId, userId, toOrgRole(locked.role));
        const marked = await this.invitations.markAccepted(
          client,
          locked.invitationId,
          userId,
          now,
        );
        if (!marked) {
          throw new GoneException({
            code: 'invitation_expired',
            message: 'Invitation is no longer valid',
          });
        }
        await this.audit.record(
          {
            orgId: locked.organizationId,
            actorUserId: userId,
            action: 'invitation.accepted',
            targetType: 'invitation',
            targetId: locked.invitationId,
            ip,
            data: { role: locked.role },
          },
          client,
        );
      });
    } catch (error) {
      if (this.isUniqueViolation(error)) {
        throw new ConflictException({
          code: 'already_member',
          message: 'That email already belongs to a member',
        });
      }
      throw error;
    }

    const user = await this.authRepository.findUserById(userId);
    if (user === null) {
      throw new UnauthorizedException({
        code: 'unauthenticated',
        message: 'Authentication required',
      });
    }
    return this.authService.createSessionForUser(user, input.device, acceptedOrganizationId);
  }

  async revoke(
    auth: AuthContext,
    orgId: string,
    invitationId: string,
    ip: string | null = null,
  ): Promise<void> {
    await this.requireMember(orgId, auth.userId, 'org.manage_members');
    const now = this.clock.now();
    await this.database.withOrgContext(orgId, auth.userId, async (client) => {
      const revoked = await this.invitations.revokeInvitation(client, orgId, invitationId, now);
      if (!revoked) {
        throw new NotFoundException({
          code: 'invitation_not_found',
          message: 'Invitation not found',
        });
      }
      await this.audit.record(
        {
          orgId,
          actorUserId: auth.userId,
          action: 'invitation.revoked',
          targetType: 'invitation',
          targetId: invitationId,
          ip,
        },
        client,
      );
    });
  }

  private assertUsable(expiresAt: Date, acceptedAt: Date | null, revokedAt: Date | null): void {
    if (
      acceptedAt !== null ||
      revokedAt !== null ||
      expiresAt.getTime() <= this.clock.now().getTime()
    ) {
      throw new GoneException({
        code: 'invitation_expired',
        message: 'Invitation is no longer valid',
      });
    }
  }

  private async requireMember(
    orgId: string,
    userId: string,
    permission: 'org.manage_members',
  ): Promise<OrganizationMembership> {
    const membership = await this.tenancy.getMembershipForUser(orgId, userId);
    if (membership === null || membership.status !== 'active') {
      throw new ForbiddenException({
        code: 'access_removed',
        message: 'You no longer have access to this organisation',
      });
    }
    if (!membership.permissions.includes(permission)) {
      throw new ForbiddenException({ code: 'forbidden', message: 'Permission denied' });
    }
    return membership;
  }

  private isUniqueViolation(error: unknown): boolean {
    return (
      typeof error === 'object' &&
      error !== null &&
      'code' in error &&
      (error as { code?: unknown }).code === '23505'
    );
  }
}
