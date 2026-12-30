abstract interface class AuthTokenStore {
  Future<String?> readRefreshToken();

  Future<void> writeRefreshToken(String refreshToken);

  Future<void> deleteRefreshToken();

  Future<String?> readActiveOrganisationId();

  Future<void> writeActiveOrganisationId(String organisationId);

  Future<void> deleteActiveOrganisationId();

  Future<String> readOrCreateInstallationId(String Function() generateId);

  Future<void> clearSessionData();
}
