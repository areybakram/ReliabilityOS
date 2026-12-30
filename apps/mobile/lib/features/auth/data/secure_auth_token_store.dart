import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../domain/auth_token_store.dart';

final class SecureAuthTokenStore implements AuthTokenStore {
  const SecureAuthTokenStore(this._storage);

  static const refreshTokenKey = 'auth.refresh_token';
  static const activeOrganisationKey = 'auth.active_organisation_id';
  static const installationKey = 'auth.installation_id';

  final FlutterSecureStorage _storage;

  @override
  Future<String?> readRefreshToken() => _storage.read(key: refreshTokenKey);

  @override
  Future<void> writeRefreshToken(String refreshToken) {
    return _storage.write(key: refreshTokenKey, value: refreshToken);
  }

  @override
  Future<void> deleteRefreshToken() {
    return _storage.delete(key: refreshTokenKey);
  }

  @override
  Future<String?> readActiveOrganisationId() {
    return _storage.read(key: activeOrganisationKey);
  }

  @override
  Future<void> writeActiveOrganisationId(String organisationId) {
    return _storage.write(key: activeOrganisationKey, value: organisationId);
  }

  @override
  Future<void> deleteActiveOrganisationId() {
    return _storage.delete(key: activeOrganisationKey);
  }

  @override
  Future<String> readOrCreateInstallationId(
    String Function() generateId,
  ) async {
    final existing = await _storage.read(key: installationKey);
    if (existing != null && existing.isNotEmpty) {
      return existing;
    }
    final created = generateId();
    await _storage.write(key: installationKey, value: created);
    return created;
  }

  @override
  Future<void> clearSessionData() async {
    await _storage.delete(key: refreshTokenKey);
    await _storage.delete(key: activeOrganisationKey);
  }
}
