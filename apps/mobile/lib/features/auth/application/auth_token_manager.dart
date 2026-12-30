import '../domain/auth_environment_ports.dart';
import '../domain/auth_failure.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_token_store.dart';
import '../domain/auth_tokens.dart';

final class AuthTokenManager {
  AuthTokenManager(this._repository, this._store, this._clock);

  final AuthRepository _repository;
  final AuthTokenStore _store;
  final AuthClock _clock;

  String? _accessToken;
  DateTime? _accessTokenExpiresAt;
  Future<AuthTokens>? _refreshInFlight;

  String? get accessToken => _accessToken;

  bool get hasValidAccessToken {
    final token = _accessToken;
    final expiresAt = _accessTokenExpiresAt;
    if (token == null || expiresAt == null) {
      return false;
    }
    return _clock.now().isBefore(
      expiresAt.subtract(const Duration(seconds: 30)),
    );
  }

  Future<void> setSessionTokens(AuthTokens tokens) async {
    _accessToken = tokens.accessToken;
    _accessTokenExpiresAt = tokens.accessTokenExpiresAt;
    await _store.writeRefreshToken(tokens.refreshToken);
  }

  Future<String?> ensureAccessToken() async {
    if (hasValidAccessToken) {
      return _accessToken;
    }
    final stored = await _store.readRefreshToken();
    if (stored == null) {
      _accessToken = null;
      _accessTokenExpiresAt = null;
      return null;
    }
    final refreshed = await refreshTokens();
    return refreshed.accessToken;
  }

  Future<AuthTokens> refreshTokens() {
    final existing = _refreshInFlight;
    if (existing != null) {
      return existing;
    }
    final future = _refreshInternal();
    _refreshInFlight = future;
    return future.whenComplete(() {
      if (identical(_refreshInFlight, future)) {
        _refreshInFlight = null;
      }
    });
  }

  Future<void> clearSession() async {
    _accessToken = null;
    _accessTokenExpiresAt = null;
    await _store.clearSessionData();
  }

  Future<AuthTokens> _refreshInternal() async {
    final refreshToken = await _store.readRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      _accessToken = null;
      _accessTokenExpiresAt = null;
      throw const AuthFailure(
        code: 'session_expired',
        message: 'Session expired',
      );
    }
    try {
      final tokens = await _repository.refresh(refreshToken);
      _accessToken = tokens.accessToken;
      _accessTokenExpiresAt = tokens.accessTokenExpiresAt;
      await _store.writeRefreshToken(tokens.refreshToken);
      return tokens;
    } on AuthFailure catch (failure) {
      if (failure.isSessionExpired) {
        _accessToken = null;
        _accessTokenExpiresAt = null;
        await _store.clearSessionData();
      }
      rethrow;
    }
  }
}
