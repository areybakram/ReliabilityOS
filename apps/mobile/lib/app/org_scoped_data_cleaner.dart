import 'package:reliabilityos_mobile/features/auth/domain/auth_environment_ports.dart';
import 'package:reliabilityos_mobile/core/cache/app_cache_cleaner.dart';

final class CompositeOrgScopedDataCleaner implements OrgScopedDataCleaner {
  const CompositeOrgScopedDataCleaner(this._cleaners);

  final List<OrgScopedDataCleaner> _cleaners;

  @override
  Future<void> clearOrganisationScopedData() async {
    for (final cleaner in _cleaners) {
      await cleaner.clearOrganisationScopedData();
    }
  }
}

final class CacheOnlyCleaner implements OrgScopedDataCleaner {
  const CacheOnlyCleaner(this._cacheCleaner);

  final AppCacheCleaner _cacheCleaner;

  @override
  Future<void> clearOrganisationScopedData() => _cacheCleaner.clearAll();
}
