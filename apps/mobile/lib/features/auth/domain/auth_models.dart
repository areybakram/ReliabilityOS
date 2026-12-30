import 'auth_tokens.dart';
import 'auth_user.dart';
import 'organisation_membership.dart';

enum AuthDevicePlatform { android, ios }

final class DeviceInfo {
  const DeviceInfo({
    required this.installationId,
    required this.platform,
    required this.appVersion,
    this.deviceName,
    this.osVersion,
    this.locale,
    this.timeZone,
  });

  final String installationId;
  final AuthDevicePlatform platform;
  final String appVersion;
  final String? deviceName;
  final String? osVersion;
  final String? locale;
  final String? timeZone;
}

final class AuthSession {
  const AuthSession({
    required this.tokens,
    required this.user,
    required this.organisations,
    required this.activeOrganisationId,
  });

  final AuthTokens tokens;
  final AuthUser user;
  final List<OrganisationMembership> organisations;
  final String? activeOrganisationId;
}

final class MfaChallenge {
  const MfaChallenge({
    required this.challengeToken,
    required this.expiresAt,
    required this.methods,
  });

  final String challengeToken;
  final DateTime expiresAt;
  final List<String> methods;
}

sealed class LoginOutcome {
  const LoginOutcome();
}

final class LoginAuthenticated extends LoginOutcome {
  const LoginAuthenticated(this.session);

  final AuthSession session;
}

final class LoginMfaRequired extends LoginOutcome {
  const LoginMfaRequired(this.challenge);

  final MfaChallenge challenge;
}

final class InvitationPreview {
  const InvitationPreview({
    required this.organizationName,
    required this.inviterName,
    required this.email,
    required this.role,
    required this.expiresAt,
  });

  final String organizationName;
  final String inviterName;
  final String email;
  final OrgRole role;
  final DateTime expiresAt;
}

final class ProfileSnapshot {
  const ProfileSnapshot({required this.user, required this.organisations});

  final AuthUser user;
  final List<OrganisationMembership> organisations;
}
