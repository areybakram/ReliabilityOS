import 'package:reliabilityos_mobile/features/auth/domain/auth_environment_ports.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_models.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_repository.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_token_store.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_tokens.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_user.dart';
import 'package:reliabilityos_mobile/features/auth/domain/organisation_membership.dart';

class FakeAuthTokenStore implements AuthTokenStore {
  FakeAuthTokenStore({
    this.refreshToken,
    this.activeOrganisationId,
    this.installationId,
  });

  String? refreshToken;
  String? activeOrganisationId;
  String? installationId;
  int clearSessionCalls = 0;

  @override
  Future<void> clearSessionData() async {
    clearSessionCalls++;
    refreshToken = null;
    activeOrganisationId = null;
  }

  @override
  Future<void> deleteActiveOrganisationId() async {
    activeOrganisationId = null;
  }

  @override
  Future<void> deleteRefreshToken() async {
    refreshToken = null;
  }

  @override
  Future<String?> readActiveOrganisationId() async => activeOrganisationId;

  @override
  Future<String> readOrCreateInstallationId(
    String Function() generateId,
  ) async {
    final existing = installationId;
    if (existing != null) {
      return existing;
    }
    final created = generateId();
    installationId = created;
    return created;
  }

  @override
  Future<String?> readRefreshToken() async => refreshToken;

  @override
  Future<void> writeActiveOrganisationId(String organisationId) async {
    activeOrganisationId = organisationId;
  }

  @override
  Future<void> writeRefreshToken(String value) async {
    refreshToken = value;
  }
}

class FakeDeviceInfoProvider implements DeviceInfoProvider {
  FakeDeviceInfoProvider([DeviceInfo? device])
    : device =
          device ??
          const DeviceInfo(
            installationId: '0198f2b0-8b7a-7a14-9d64-2f7d9f0c1234',
            platform: AuthDevicePlatform.android,
            appVersion: '0.1.0',
            deviceName: 'Test Phone',
            osVersion: '17',
          );

  DeviceInfo device;

  @override
  Future<DeviceInfo> currentDevice() async => device;
}

class FakeOrgScopedDataCleaner implements OrgScopedDataCleaner {
  int clearCount = 0;

  @override
  Future<void> clearOrganisationScopedData() async {
    clearCount++;
  }
}

class FakePendingActionGuard implements PendingActionGuard {
  FakePendingActionGuard({this.pending = false});

  bool pending;
  int checks = 0;

  @override
  Future<bool> hasPendingActions() async {
    checks++;
    return pending;
  }
}

class FakeAuthClock implements AuthClock {
  FakeAuthClock([DateTime? current])
    : current = current ?? DateTime.utc(2027, 1, 10, 10);

  DateTime current;

  @override
  DateTime now() => current;

  void advance(Duration duration) {
    current = current.add(duration);
  }
}

class FakeAuthRepository implements AuthRepository {
  int loginCalls = 0;
  int refreshCalls = 0;
  int logoutCalls = 0;
  int fetchProfileCalls = 0;
  int forgotCalls = 0;
  int resetCalls = 0;
  int previewCalls = 0;
  int acceptCalls = 0;
  String? lastLoginEmail;
  String? lastLogoutToken;
  String? lastResetToken;
  String? lastResetPassword;
  String? lastPreviewToken;
  String? lastAcceptToken;
  String? lastAcceptFullName;

  Future<LoginOutcome> Function(
    String email,
    String password,
    DeviceInfo device,
  )?
  loginHandler;
  Future<AuthSession> Function(String challengeToken, String code)?
  verifyMfaHandler;
  Future<AuthSession> Function(String challengeToken, String recoveryCode)?
  verifyRecoveryHandler;
  Future<AuthTokens> Function(String refreshToken)? refreshHandler;
  Future<void> Function(String refreshToken)? logoutHandler;
  Future<ProfileSnapshot> Function(String accessToken)? fetchProfileHandler;
  Future<void> Function(String email)? forgotHandler;
  Future<void> Function(String token, String newPassword)? resetHandler;
  Future<InvitationPreview> Function(String token)? previewHandler;
  Future<AuthSession> Function(
    String token,
    String fullName,
    String password,
    DeviceInfo device,
  )?
  acceptHandler;

  @override
  Future<AuthSession> acceptInvitation({
    required String token,
    required String fullName,
    required String password,
    required DeviceInfo device,
  }) async {
    acceptCalls++;
    lastAcceptToken = token;
    lastAcceptFullName = fullName;
    final handler = acceptHandler;
    if (handler == null) {
      throw StateError('Unexpected acceptInvitation call');
    }
    return handler(token, fullName, password, device);
  }

  @override
  Future<ProfileSnapshot> fetchProfile(String accessToken) async {
    fetchProfileCalls++;
    final handler = fetchProfileHandler;
    if (handler == null) {
      throw StateError('Unexpected fetchProfile call');
    }
    return handler(accessToken);
  }

  @override
  Future<InvitationPreview> fetchInvitationPreview(String token) async {
    previewCalls++;
    lastPreviewToken = token;
    final handler = previewHandler;
    if (handler == null) {
      throw StateError('Unexpected fetchInvitationPreview call');
    }
    return handler(token);
  }

  @override
  Future<void> logout(String refreshToken) async {
    logoutCalls++;
    lastLogoutToken = refreshToken;
    final handler = logoutHandler;
    if (handler != null) {
      await handler(refreshToken);
    }
  }

  @override
  Future<LoginOutcome> login({
    required String email,
    required String password,
    required DeviceInfo device,
  }) async {
    loginCalls++;
    lastLoginEmail = email;
    final handler = loginHandler;
    if (handler == null) {
      throw StateError('Unexpected login call');
    }
    return handler(email, password, device);
  }

  @override
  Future<AuthTokens> refresh(String refreshToken) async {
    refreshCalls++;
    final handler = refreshHandler;
    if (handler == null) {
      throw StateError('Unexpected refresh call');
    }
    return handler(refreshToken);
  }

  @override
  Future<void> requestPasswordReset(String email) async {
    forgotCalls++;
    final handler = forgotHandler;
    if (handler != null) {
      await handler(email);
    }
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    resetCalls++;
    lastResetToken = token;
    lastResetPassword = newPassword;
    final handler = resetHandler;
    if (handler != null) {
      await handler(token, newPassword);
    }
  }

  @override
  Future<AuthSession> verifyMfa({
    required String challengeToken,
    required String code,
  }) async {
    final handler = verifyMfaHandler;
    if (handler == null) {
      throw StateError('Unexpected verifyMfa call');
    }
    return handler(challengeToken, code);
  }

  @override
  Future<AuthSession> verifyRecoveryCode({
    required String challengeToken,
    required String recoveryCode,
  }) async {
    final handler = verifyRecoveryHandler;
    if (handler == null) {
      throw StateError('Unexpected verifyRecoveryCode call');
    }
    return handler(challengeToken, recoveryCode);
  }
}

AuthUser testUser({
  String id = '0198f2b0-0000-7000-8000-000000000001',
  String email = 'sara@northpeak.dev',
  String fullName = 'Sara Ahmed',
}) {
  return AuthUser(
    id: id,
    fullName: fullName,
    email: email,
    phoneE164: null,
    phoneVerified: false,
    mfaEnabled: true,
    createdAt: DateTime.utc(2027, 1, 1),
  );
}

OrganisationMembership testOrganisation({
  required String id,
  required String name,
  OrgRole role = OrgRole.responder,
}) {
  return OrganisationMembership(
    organizationId: id,
    name: name,
    role: role,
    status: OrgStatus.active,
    permissions: const {
      'incident.view',
      'incident.respond',
      'session.manage_self',
    },
  );
}

AuthTokens testTokens({
  String accessToken = 'access-token-1',
  String refreshToken = 'refresh-token-1',
  DateTime? accessExpiresAt,
}) {
  return AuthTokens(
    accessToken: accessToken,
    accessTokenExpiresAt: accessExpiresAt ?? DateTime.utc(2027, 1, 10, 10, 10),
    refreshToken: refreshToken,
    refreshTokenExpiresAt: DateTime.utc(2027, 2, 9, 10),
  );
}

AuthSession testSession({
  AuthUser? user,
  List<OrganisationMembership>? organisations,
  String? activeOrganisationId,
  AuthTokens? tokens,
}) {
  final orgs =
      organisations ??
      [
        testOrganisation(
          id: '0198f2b0-0000-7000-8000-000000000101',
          name: 'Northpeak Studio',
        ),
      ];
  return AuthSession(
    tokens: tokens ?? testTokens(),
    user: user ?? testUser(),
    organisations: orgs,
    activeOrganisationId: activeOrganisationId ?? orgs.first.organizationId,
  );
}
