import 'auth_models.dart';
import 'auth_tokens.dart';

abstract interface class AuthRepository {
  Future<LoginOutcome> login({
    required String email,
    required String password,
    required DeviceInfo device,
  });

  Future<AuthSession> verifyMfa({
    required String challengeToken,
    required String code,
  });

  Future<AuthSession> verifyRecoveryCode({
    required String challengeToken,
    required String recoveryCode,
  });

  Future<AuthTokens> refresh(String refreshToken);

  Future<void> logout(String refreshToken);

  Future<ProfileSnapshot> fetchProfile(String accessToken);

  Future<void> requestPasswordReset(String email);

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  });

  Future<InvitationPreview> fetchInvitationPreview(String token);

  Future<AuthSession> acceptInvitation({
    required String token,
    required String fullName,
    required String password,
    required DeviceInfo device,
  });
}
