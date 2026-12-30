final class AuthUser {
  const AuthUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneE164,
    required this.phoneVerified,
    required this.mfaEnabled,
    required this.createdAt,
  });

  final String id;
  final String fullName;
  final String email;
  final String? phoneE164;
  final bool phoneVerified;
  final bool mfaEnabled;
  final DateTime createdAt;
}
