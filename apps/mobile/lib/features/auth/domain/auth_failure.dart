final class AuthFailure implements Exception {
  const AuthFailure({
    required this.code,
    this.message = '',
    this.retryAfterSeconds,
  });

  final String code;
  final String message;
  final int? retryAfterSeconds;

  bool get isSessionExpired =>
      code == 'session_expired' || code == 'unauthenticated';

  bool get isAccessRemoved => code == 'access_removed';

  @override
  String toString() => 'AuthFailure($code)';
}
