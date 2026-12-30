import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/app_clock.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/catalog_models.dart';
import '../domain/catalog_repository.dart';
import 'catalog_providers.dart';

final class ServiceDetailArgs {
  const ServiceDetailArgs({required this.orgId, required this.serviceId});

  final String orgId;
  final String serviceId;

  @override
  bool operator ==(Object other) {
    return other is ServiceDetailArgs &&
        other.orgId == orgId &&
        other.serviceId == serviceId;
  }

  @override
  int get hashCode => Object.hash(orgId, serviceId);
}

final class ServiceDetailState {
  const ServiceDetailState({
    this.detail,
    this.fetchedAt,
    this.fromCache = false,
    this.loading = false,
    this.refreshing = false,
    this.failure,
  });

  final ServiceDetail? detail;
  final DateTime? fetchedAt;
  final bool fromCache;
  final bool loading;
  final bool refreshing;
  final CatalogFailureKind? failure;

  bool get hasData => detail != null;

  ServiceDetailState copyWith({
    ServiceDetail? detail,
    DateTime? fetchedAt,
    bool? fromCache,
    bool? loading,
    bool? refreshing,
    CatalogFailureKind? failure,
    bool clearFailure = false,
  }) {
    return ServiceDetailState(
      detail: detail ?? this.detail,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      fromCache: fromCache ?? this.fromCache,
      loading: loading ?? this.loading,
      refreshing: refreshing ?? this.refreshing,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

final serviceDetailProvider =
    AsyncNotifierProvider.family<
      ServiceDetailController,
      ServiceDetailState,
      ServiceDetailArgs
    >(ServiceDetailController.new);

class ServiceDetailController extends AsyncNotifier<ServiceDetailState> {
  ServiceDetailController(this.args);

  final ServiceDetailArgs args;
  late CatalogRepository _repository;
  late AppClock _clock;

  @override
  Future<ServiceDetailState> build() async {
    _repository = ref.watch(catalogRepositoryProvider);
    _clock = ref.watch(catalogClockProvider);
    final cached = await _repository.readServiceDetail(
      orgId: args.orgId,
      serviceId: args.serviceId,
    );
    if (cached == null) {
      return const ServiceDetailState(loading: true);
    }
    return ServiceDetailState(
      detail: cached.value,
      fetchedAt: cached.fetchedAt,
      fromCache: true,
      refreshing: true,
    );
  }

  ServiceDetailState get _current =>
      state.value ?? const ServiceDetailState(loading: true);

  Future<void> refresh() async {
    final current = _current;
    state = AsyncData(
      current.copyWith(
        loading: !current.hasData,
        refreshing: current.hasData,
        clearFailure: true,
      ),
    );
    try {
      final fetched = await _repository.fetchServiceDetail(
        orgId: args.orgId,
        serviceId: args.serviceId,
      );
      state = AsyncData(
        current.copyWith(
          detail: fetched.value,
          fetchedAt: fetched.fetchedAt,
          fromCache: false,
          loading: false,
          refreshing: false,
          clearFailure: true,
        ),
      );
    } on Object catch (error) {
      final failure = classifyCatalogFailure(mapApiFailure(error));
      state = AsyncData(
        current.copyWith(
          loading: false,
          refreshing: false,
          fromCache: current.hasData,
          failure: failure,
        ),
      );
    }
  }

  DateTime now() => _clock.now();
}
