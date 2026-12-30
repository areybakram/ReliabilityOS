import 'catalog_models.dart';

abstract interface class CatalogRepository {
  Future<List<CatalogClient>> fetchClients(String orgId);

  Future<CachedValue<ServiceListResult>?> readServiceList({
    required String orgId,
    required ServiceListFilter filter,
    String? cursor,
  });

  Future<CachedValue<ServiceListResult>> fetchServiceList({
    required String orgId,
    required ServiceListFilter filter,
    String? cursor,
  });

  Future<CachedValue<ServiceDetail>?> readServiceDetail({
    required String orgId,
    required String serviceId,
  });

  Future<CachedValue<ServiceDetail>> fetchServiceDetail({
    required String orgId,
    required String serviceId,
  });

  Future<CachedValue<ClientDetail>?> readClientDetail({
    required String orgId,
    required String clientId,
  });

  Future<CachedValue<ClientDetail>> fetchClientDetail({
    required String orgId,
    required String clientId,
  });
}
