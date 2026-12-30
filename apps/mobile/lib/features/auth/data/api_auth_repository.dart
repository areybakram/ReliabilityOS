import 'package:api_contracts/api_contracts.dart' as api;
import 'package:dio/dio.dart';

import '../domain/auth_failure.dart';
import '../domain/auth_models.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_tokens.dart';
import '../domain/auth_user.dart';
import '../domain/organisation_membership.dart';
import 'auth_error_mapping.dart';

const _publicExtra = <String, dynamic>{
  'skipAuth': true,
  'skipAuthRefresh': true,
};

final class ApiAuthRepository implements AuthRepository {
  const ApiAuthRepository(this._authApi, this._meApi);

  final api.AuthApi _authApi;
  final api.MeApi _meApi;

  @override
  Future<LoginOutcome> login({
    required String email,
    required String password,
    required DeviceInfo device,
  }) {
    return _guard(() async {
      final response = await _authApi.login(
        loginRequest: api.LoginRequest(
          (builder) => builder
            ..email = email
            ..password = password
            ..device.replace(_deviceContext(device)),
        ),
        extra: {'skipAuth': true, 'skipAuthRefresh': true},
      );
      final result = response.data;
      if (result == null) {
        throw const AuthFailure(code: 'unexpected_response');
      }
      if (result.status == api.LoginResultStatusEnum.mfaRequired) {
        final challengeToken = result.challengeToken;
        final expiresAt = result.challengeExpiresAt;
        if (challengeToken == null || expiresAt == null) {
          throw const AuthFailure(code: 'unexpected_response');
        }
        final methods = result.mfaMethods;
        return LoginMfaRequired(
          MfaChallenge(
            challengeToken: challengeToken,
            expiresAt: expiresAt,
            methods: methods == null
                ? const <String>[]
                : methods
                      .map((method) => method.toString())
                      .toList(growable: false),
          ),
        );
      }
      return LoginAuthenticated(_sessionFromLoginResult(result));
    });
  }

  @override
  Future<AuthSession> verifyMfa({
    required String challengeToken,
    required String code,
  }) {
    return _guard(() async {
      final response = await _authApi.verifyMfaChallenge(
        mfaVerifyRequest: api.MfaVerifyRequest(
          (builder) => builder
            ..challengeToken = challengeToken
            ..code = code,
        ),
        extra: {'skipAuth': true, 'skipAuthRefresh': true},
      );
      return _sessionFrom(response.data);
    });
  }

  @override
  Future<AuthSession> verifyRecoveryCode({
    required String challengeToken,
    required String recoveryCode,
  }) {
    return _guard(() async {
      final response = await _authApi.completeMfaWithRecoveryCode(
        mfaRecoveryRequest: api.MfaRecoveryRequest(
          (builder) => builder
            ..challengeToken = challengeToken
            ..recoveryCode = recoveryCode,
        ),
        extra: {'skipAuth': true, 'skipAuthRefresh': true},
      );
      return _sessionFrom(response.data);
    });
  }

  @override
  Future<AuthTokens> refresh(String refreshToken) {
    return _guard(() async {
      final response = await _authApi.refreshSession(
        refreshRequest: api.RefreshRequest(
          (builder) => builder..refreshToken = refreshToken,
        ),
        extra: {'skipAuth': true, 'skipAuthRefresh': true},
      );
      final data = response.data;
      if (data == null) {
        throw const AuthFailure(code: 'unexpected_response');
      }
      return _tokensFrom(data);
    });
  }

  @override
  Future<void> logout(String refreshToken) {
    return _guard(() async {
      await _authApi.logout(
        logoutRequest: api.LogoutRequest(
          (builder) => builder..refreshToken = refreshToken,
        ),
        extra: {'skipAuth': true, 'skipAuthRefresh': true},
      );
    });
  }

  @override
  Future<ProfileSnapshot> fetchProfile(String accessToken) {
    return _guard(() async {
      final response = await _meApi.getMe(
        headers: {'Authorization': 'Bearer $accessToken'},
      );
      final data = response.data;
      if (data == null) {
        throw const AuthFailure(code: 'unexpected_response');
      }
      return ProfileSnapshot(
        user: _userFrom(data.user),
        organisations: data.organizations
            .map(_membershipFrom)
            .toList(growable: false),
      );
    });
  }

  @override
  Future<void> requestPasswordReset(String email) {
    return _guard(() async {
      await _authApi.requestPasswordReset(
        forgotPasswordRequest: api.ForgotPasswordRequest(
          (builder) => builder..email = email,
        ),
        extra: _publicExtra,
      );
    });
  }

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) {
    return _guard(() async {
      await _authApi.resetPassword(
        resetPasswordRequest: api.ResetPasswordRequest(
          (builder) => builder
            ..token = token
            ..newPassword = newPassword,
        ),
        extra: _publicExtra,
      );
    });
  }

  @override
  Future<InvitationPreview> fetchInvitationPreview(String token) {
    return _guard(() async {
      final response = await _authApi.getInvitationPreview(
        token: token,
        extra: _publicExtra,
      );
      final data = response.data;
      if (data == null) {
        throw const AuthFailure(code: 'unexpected_response');
      }
      return InvitationPreview(
        organizationName: data.organizationName,
        inviterName: data.inviterName,
        email: data.email,
        role: _orgRoleFromApi(data.role),
        expiresAt: data.expiresAt,
      );
    });
  }

  @override
  Future<AuthSession> acceptInvitation({
    required String token,
    required String fullName,
    required String password,
    required DeviceInfo device,
  }) {
    return _guard(() async {
      final response = await _authApi.acceptInvitation(
        token: token,
        acceptInvitationRequest: api.AcceptInvitationRequest(
          (builder) => builder
            ..fullName = fullName
            ..password = password
            ..device.replace(_deviceContext(device)),
        ),
        extra: _publicExtra,
      );
      return _sessionFrom(response.data);
    });
  }

  Future<T> _guard<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on DioException catch (error) {
      throw mapDioFailure(error);
    }
  }

  api.DeviceContext _deviceContext(DeviceInfo device) {
    final builder = api.DeviceContextBuilder()
      ..installationId = device.installationId
      ..platform = device.platform == AuthDevicePlatform.ios
          ? api.DevicePlatform.ios
          : api.DevicePlatform.android
      ..appVersion = device.appVersion;
    final deviceName = device.deviceName;
    if (deviceName != null) {
      builder.deviceName = deviceName;
    }
    final osVersion = device.osVersion;
    if (osVersion != null) {
      builder.osVersion = osVersion;
    }
    final locale = device.locale;
    if (locale != null) {
      builder.locale = locale;
    }
    final timeZone = device.timeZone;
    if (timeZone != null) {
      builder.timeZone = timeZone;
    }
    return builder.build();
  }

  AuthSession _sessionFrom(api.AuthSession? session) {
    if (session == null) {
      throw const AuthFailure(code: 'unexpected_response');
    }
    return AuthSession(
      tokens: AuthTokens(
        accessToken: session.accessToken,
        accessTokenExpiresAt: session.accessTokenExpiresAt,
        refreshToken: session.refreshToken,
        refreshTokenExpiresAt: session.refreshTokenExpiresAt,
      ),
      user: _userFrom(session.user),
      organisations: session.organizations
          .map(_membershipFrom)
          .toList(growable: false),
      activeOrganisationId: session.activeOrganizationId,
    );
  }

  AuthSession _sessionFromLoginResult(api.LoginResult result) {
    final accessToken = result.accessToken;
    final accessExpires = result.accessTokenExpiresAt;
    final refreshToken = result.refreshToken;
    final refreshExpires = result.refreshTokenExpiresAt;
    final user = result.user;
    final organisations = result.organizations;
    if (accessToken == null ||
        accessExpires == null ||
        refreshToken == null ||
        refreshExpires == null ||
        user == null ||
        organisations == null) {
      throw const AuthFailure(code: 'unexpected_response');
    }
    return AuthSession(
      tokens: AuthTokens(
        accessToken: accessToken,
        accessTokenExpiresAt: accessExpires,
        refreshToken: refreshToken,
        refreshTokenExpiresAt: refreshExpires,
      ),
      user: _userFrom(user),
      organisations: organisations.map(_membershipFrom).toList(growable: false),
      activeOrganisationId: result.activeOrganizationId,
    );
  }

  AuthTokens _tokensFrom(api.TokenPair pair) {
    return AuthTokens(
      accessToken: pair.accessToken,
      accessTokenExpiresAt: pair.accessTokenExpiresAt,
      refreshToken: pair.refreshToken,
      refreshTokenExpiresAt: pair.refreshTokenExpiresAt,
    );
  }

  AuthUser _userFrom(api.User user) {
    return AuthUser(
      id: user.id,
      fullName: user.fullName,
      email: user.email,
      phoneE164: user.phoneE164,
      phoneVerified: user.phoneVerified,
      mfaEnabled: user.mfaEnabled,
      createdAt: user.createdAt,
    );
  }

  OrganisationMembership _membershipFrom(
    api.OrganizationMembership membership,
  ) {
    final role = switch (membership.role) {
      api.OrganizationMembershipRoleEnum.owner => OrgRole.owner,
      api.OrganizationMembershipRoleEnum.admin => OrgRole.admin,
      api.OrganizationMembershipRoleEnum.responder => OrgRole.responder,
      _ => OrgRole.observer,
    };
    final status =
        membership.status == api.OrganizationMembershipStatusEnum.suspended
        ? OrgStatus.suspended
        : OrgStatus.active;
    return OrganisationMembership(
      organizationId: membership.organizationId,
      name: membership.name,
      role: role,
      status: status,
      permissions: membership.permissions.toSet(),
    );
  }

  OrgRole _orgRoleFromApi(api.OrgRole role) {
    if (role == api.OrgRole.owner) {
      return OrgRole.owner;
    }
    if (role == api.OrgRole.admin) {
      return OrgRole.admin;
    }
    if (role == api.OrgRole.responder) {
      return OrgRole.responder;
    }
    return OrgRole.observer;
  }
}
