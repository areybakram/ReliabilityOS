import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../domain/auth_environment_ports.dart';

final class SecureStorageOrgScopedDataCleaner implements OrgScopedDataCleaner {
  const SecureStorageOrgScopedDataCleaner(this._storage);

  static const orgCachePrefix = 'org.cache.';

  final FlutterSecureStorage _storage;

  @override
  Future<void> clearOrganisationScopedData() async {
    final values = await _storage.readAll();
    for (final key in values.keys) {
      if (key.startsWith(orgCachePrefix)) {
        await _storage.delete(key: key);
      }
    }
  }
}

final class SystemAuthClock implements AuthClock {
  const SystemAuthClock();

  @override
  DateTime now() => DateTime.now();
}
