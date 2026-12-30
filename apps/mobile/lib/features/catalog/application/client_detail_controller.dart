import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/app_clock.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/catalog_models.dart';
import '../domain/catalog_repository.dart';
import 'catalog_providers.dart';

final class ClientDetailArgs {
  const ClientDetailArgs({required this.orgId, required this.clientId});

  final String orgId;
  final String clientId;

  @override
  bool operator ==(Object other) {
    return other is ClientDetailArgs &&
        other.orgId == orgId &&
        other.clientId == clientId;
  }

  @override
  int get hashCode => Object.hash(orgId, clientId);
}

final class ClientDetailState {
  const ClientDetailState({
    this.detail,
    this.fetchedAt,
    this.fromCache = false,
    this.loading = false,
    this.refreshing = false,
    this.failure,
  });

  final ClientDetail? detail;
  final DateTime? fetchedAt;
  final bool fromCache;
  final bool loading;
  final bool refreshing;
  final CatalogFailureKind? failure;

  bool get hasData => detail != null;

  ClientDetailState copyWith({
    ClientDetail? detail,
    DateTime? fetchedAt,
    bool? fromCache,
    bool? loading,
    bool? refreshing,
    CatalogFailureKind? failure,
    bool clearFailure = false,
  }) {
    return ClientDetailState(
      detail: detail ?? this.detail,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      fromCache: fromCache ?? this.fromCache,
      loading: loading ?? this.loading,
      refreshing: refreshing ?? this.refreshing,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

final clientDetailProvider =
    AsyncNotifierProvider.family<
      ClientDetailController,
      ClientDetailState,
      ClientDetailArgs
    >(ClientDetailController.new);

class ClientDetailController extends AsyncNotifier<ClientDetailState> {
  ClientDetailController(this.args);

  final ClientDetailArgs args;
  late CatalogRepository _repository;
  late AppClock _clock;

  @override
  Future<ClientDetailState> build() async {
    _repository = ref.watch(catalogRepositoryProvider);
    _clock = ref.watch(catalogClockProvider);
    final cached = await _repository.readClientDetail(
      orgId: args.orgId,
      clientId: args.clientId,
    );
    if (cached == null) {
      return const ClientDetailState(loading: true);
    }
    return ClientDetailState(
      detail: cached.value,
      fetchedAt: cached.fetchedAt,
      fromCache: true,
      refreshing: true,
    );
  }

  ClientDetailState get _current =>
      state.value ?? const ClientDetailState(loading: true);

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
      final fetched = await _repository.fetchClientDetail(
        orgId: args.orgId,
        clientId: args.clientId,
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
