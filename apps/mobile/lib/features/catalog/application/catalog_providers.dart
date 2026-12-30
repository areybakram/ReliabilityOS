import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/app_clock.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/catalog_models.dart';
import '../domain/catalog_repository.dart';

final catalogClockProvider = Provider<AppClock>((ref) {
  return const SystemClock();
});

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  throw UnimplementedError('catalogRepositoryProvider must be overridden.');
});

final catalogClientsProvider =
    FutureProvider.family<List<CatalogClient>, String>((ref, orgId) {
      return ref.watch(catalogRepositoryProvider).fetchClients(orgId);
    });

CatalogFailureKind classifyCatalogFailure(ApiFailure failure) {
  if (failure.isOffline) {
    return CatalogFailureKind.offline;
  }
  if (failure.isAccessRemoved) {
    return CatalogFailureKind.accessRemoved;
  }
  if (failure.isForbidden) {
    return CatalogFailureKind.forbidden;
  }
  if (failure.isNotFound) {
    return CatalogFailureKind.notFound;
  }
  if (failure.isValidation) {
    return CatalogFailureKind.validation;
  }
  return CatalogFailureKind.unknown;
}
