import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/app_clock.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/catalog_models.dart';
import '../domain/catalog_repository.dart';
import 'catalog_providers.dart';

final class CatalogListArgs {
  const CatalogListArgs({required this.orgId, required this.filter});

  final String orgId;
  final ServiceListFilter filter;

  @override
  bool operator ==(Object other) {
    return other is CatalogListArgs &&
        other.orgId == orgId &&
        other.filter.query == filter.query &&
        other.filter.clientId == filter.clientId &&
        other.filter.openIncident == filter.openIncident &&
        other.filter.critical == filter.critical &&
        other.filter.archived == filter.archived;
  }

  @override
  int get hashCode => Object.hash(
    orgId,
    filter.query,
    filter.clientId,
    filter.openIncident,
    filter.critical,
    filter.archived,
  );
}

final class CatalogListState {
  const CatalogListState({
    required this.filter,
    this.result,
    this.fetchedAt,
    this.fromCache = false,
    this.loading = false,
    this.refreshing = false,
    this.loadingMore = false,
    this.failure,
  });

  final ServiceListFilter filter;
  final ServiceListResult? result;
  final DateTime? fetchedAt;
  final bool fromCache;
  final bool loading;
  final bool refreshing;
  final bool loadingMore;
  final CatalogFailureKind? failure;

  bool get hasData => result != null;

  CatalogListState copyWith({
    ServiceListFilter? filter,
    ServiceListResult? result,
    DateTime? fetchedAt,
    bool? fromCache,
    bool? loading,
    bool? refreshing,
    bool? loadingMore,
    CatalogFailureKind? failure,
    bool clearFailure = false,
  }) {
    return CatalogListState(
      filter: filter ?? this.filter,
      result: result ?? this.result,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      fromCache: fromCache ?? this.fromCache,
      loading: loading ?? this.loading,
      refreshing: refreshing ?? this.refreshing,
      loadingMore: loadingMore ?? this.loadingMore,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

final catalogListProvider =
    AsyncNotifierProvider.family<
      CatalogListController,
      CatalogListState,
      CatalogListArgs
    >(CatalogListController.new);

class CatalogListController extends AsyncNotifier<CatalogListState> {
  CatalogListController(this.args);

  final CatalogListArgs args;
  late CatalogRepository _repository;
  late AppClock _clock;

  @override
  Future<CatalogListState> build() async {
    _repository = ref.watch(catalogRepositoryProvider);
    _clock = ref.watch(catalogClockProvider);
    final cached = await _repository.readServiceList(
      orgId: args.orgId,
      filter: args.filter,
      cursor: null,
    );
    if (cached == null) {
      return CatalogListState(filter: args.filter, loading: true);
    }
    return CatalogListState(
      filter: args.filter,
      result: cached.value,
      fetchedAt: cached.fetchedAt,
      fromCache: true,
      refreshing: true,
    );
  }

  CatalogListState get _current =>
      state.value ?? CatalogListState(filter: args.filter, loading: true);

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
      final fetched = await _repository.fetchServiceList(
        orgId: args.orgId,
        filter: args.filter,
        cursor: null,
      );
      state = AsyncData(
        current.copyWith(
          result: fetched.value,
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

  Future<void> loadMore() async {
    final current = _current;
    final result = current.result;
    final cursor = result?.nextCursor;
    if (result == null ||
        !result.hasMore ||
        cursor == null ||
        current.loadingMore) {
      return;
    }
    state = AsyncData(current.copyWith(loadingMore: true));
    try {
      final fetched = await _repository.fetchServiceList(
        orgId: args.orgId,
        filter: args.filter,
        cursor: cursor,
      );
      final merged = ServiceListResult(
        serverNow: fetched.value.serverNow,
        summary: fetched.value.summary,
        items: [...result.items, ...fetched.value.items],
        hasMore: fetched.value.hasMore,
        nextCursor: fetched.value.nextCursor,
      );
      state = AsyncData(
        current.copyWith(
          result: merged,
          fetchedAt: fetched.fetchedAt,
          fromCache: false,
          loadingMore: false,
          clearFailure: true,
        ),
      );
    } on Object catch (error) {
      final failure = classifyCatalogFailure(mapApiFailure(error));
      state = AsyncData(current.copyWith(loadingMore: false, failure: failure));
    }
  }

  DateTime now() => _clock.now();
}
