import 'dart:convert';

import 'package:api_contracts/api_contracts.dart' as api;

import '../../../core/cache/document_cache.dart';
import '../../../core/clock/app_clock.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/catalog_models.dart';
import '../domain/catalog_repository.dart';
import 'catalog_data_mappers.dart';

final class ApiCatalogRepository implements CatalogRepository {
  ApiCatalogRepository(
    this._catalogApi,
    this._servicesApi,
    this._cache,
    this._clock,
  ) : _mapper = const CatalogDtoMapper();

  final api.CatalogApi _catalogApi;
  final api.ServicesApi _servicesApi;
  final DocumentCache _cache;
  final AppClock _clock;
  final CatalogDtoMapper _mapper;

  @override
  Future<List<CatalogClient>> fetchClients(String orgId) async {
    try {
      final response = await _catalogApi.listClients(orgId: orgId);
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      return dto
          .map((client) => CatalogClient(id: client.id, name: client.name))
          .toList(growable: false);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<CachedValue<ServiceListResult>?> readServiceList({
    required String orgId,
    required ServiceListFilter filter,
    String? cursor,
  }) {
    return _read<ServiceListResult>(
      orgId: orgId,
      key: catalogServiceListCacheKey(filter, cursor),
      decode: catalogDecodeServiceList,
    );
  }

  @override
  Future<CachedValue<ServiceListResult>> fetchServiceList({
    required String orgId,
    required ServiceListFilter filter,
    String? cursor,
  }) async {
    try {
      final response = await _servicesApi.listServices(
        orgId: orgId,
        q: filter.query.trim().isEmpty ? null : filter.query.trim(),
        clientId: filter.clientId,
        openIncident: filter.openIncident,
        critical: filter.critical,
        archived: filter.archived,
        cursor: cursor,
        limit: 30,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final result = _mapper.serviceList(dto);
      final fetchedAt = _clock.now();
      await _write(
        orgId: orgId,
        key: catalogServiceListCacheKey(filter, cursor),
        payload: catalogEncodeServiceList(result),
        fetchedAt: fetchedAt,
        serverNow: result.serverNow,
      );
      return CachedValue(value: result, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<CachedValue<ServiceDetail>?> readServiceDetail({
    required String orgId,
    required String serviceId,
  }) {
    return _read<ServiceDetail>(
      orgId: orgId,
      key: catalogServiceDetailCacheKey(serviceId),
      decode: catalogDecodeServiceDetail,
    );
  }

  @override
  Future<CachedValue<ServiceDetail>> fetchServiceDetail({
    required String orgId,
    required String serviceId,
  }) async {
    try {
      final response = await _servicesApi.getService(
        orgId: orgId,
        serviceId: serviceId,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final detail = _mapper.serviceDetail(dto);
      final fetchedAt = _clock.now();
      await _write(
        orgId: orgId,
        key: catalogServiceDetailCacheKey(serviceId),
        payload: catalogEncodeServiceDetail(detail),
        fetchedAt: fetchedAt,
        serverNow: detail.serverNow,
      );
      return CachedValue(value: detail, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<CachedValue<ClientDetail>?> readClientDetail({
    required String orgId,
    required String clientId,
  }) {
    return _read<ClientDetail>(
      orgId: orgId,
      key: catalogClientDetailCacheKey(clientId),
      decode: catalogDecodeClientDetail,
    );
  }

  @override
  Future<CachedValue<ClientDetail>> fetchClientDetail({
    required String orgId,
    required String clientId,
  }) async {
    try {
      final response = await _servicesApi.getClient(
        orgId: orgId,
        clientId: clientId,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final detail = _mapper.clientDetail(dto);
      final fetchedAt = _clock.now();
      await _write(
        orgId: orgId,
        key: catalogClientDetailCacheKey(clientId),
        payload: catalogEncodeClientDetail(detail),
        fetchedAt: fetchedAt,
        serverNow: detail.serverNow,
      );
      return CachedValue(value: detail, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  Future<CachedValue<T>?> _read<T>({
    required String orgId,
    required String key,
    required T Function(Object? raw) decode,
  }) async {
    final cached = await _cache.read(orgId: orgId, key: key);
    if (cached == null) {
      return null;
    }
    try {
      final decoded = jsonDecode(cached.payloadJson);
      return CachedValue(value: decode(decoded), fetchedAt: cached.fetchedAt);
    } on Object {
      return null;
    }
  }

  Future<void> _write({
    required String orgId,
    required String key,
    required Object? payload,
    required DateTime fetchedAt,
    required DateTime serverNow,
  }) {
    return _cache.write(
      orgId: orgId,
      key: key,
      payloadJson: jsonEncode(payload),
      fetchedAt: fetchedAt,
      serverNow: serverNow,
    );
  }
}
