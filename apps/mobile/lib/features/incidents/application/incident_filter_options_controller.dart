import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/app_clock.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/incident_models.dart';
import '../domain/incident_repository.dart';
import 'incidents_providers.dart';

final class FilterOptionsArgs {
  const FilterOptionsArgs({required this.orgId});

  final String orgId;

  @override
  bool operator ==(Object other) =>
      other is FilterOptionsArgs && other.orgId == orgId;

  @override
  int get hashCode => orgId.hashCode;
}

final class IncidentFilterOptionsState {
  const IncidentFilterOptionsState({
    this.options,
    this.fetchedAt,
    this.fromCache = false,
    this.loading = false,
    this.refreshing = false,
    this.failure,
  });

  final IncidentFilterOptions? options;
  final DateTime? fetchedAt;
  final bool fromCache;
  final bool loading;
  final bool refreshing;
  final IncidentFailureKind? failure;

  bool get hasData => options != null;

  IncidentFilterOptionsState copyWith({
    IncidentFilterOptions? options,
    DateTime? fetchedAt,
    bool? fromCache,
    bool? loading,
    bool? refreshing,
    IncidentFailureKind? failure,
    bool clearFailure = false,
  }) {
    return IncidentFilterOptionsState(
      options: options ?? this.options,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      fromCache: fromCache ?? this.fromCache,
      loading: loading ?? this.loading,
      refreshing: refreshing ?? this.refreshing,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

final incidentFilterOptionsProvider =
    AsyncNotifierProvider.family<
      IncidentFilterOptionsController,
      IncidentFilterOptionsState,
      FilterOptionsArgs
    >(IncidentFilterOptionsController.new);

class IncidentFilterOptionsController
    extends AsyncNotifier<IncidentFilterOptionsState> {
  IncidentFilterOptionsController(this.args);

  final FilterOptionsArgs args;
  late IncidentRepository _repository;
  late AppClock _clock;

  @override
  Future<IncidentFilterOptionsState> build() async {
    _repository = ref.watch(incidentRepositoryProvider);
    _clock = ref.watch(incidentClockProvider);
    final cached = await _repository.readFilterOptions(orgId: args.orgId);
    if (cached == null) {
      return const IncidentFilterOptionsState(loading: true);
    }
    return IncidentFilterOptionsState(
      options: cached.value,
      fetchedAt: cached.fetchedAt,
      fromCache: true,
      refreshing: true,
    );
  }

  IncidentFilterOptionsState get _current =>
      state.value ?? const IncidentFilterOptionsState(loading: true);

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
      final fetched = await _repository.fetchFilterOptions(orgId: args.orgId);
      state = AsyncData(
        current.copyWith(
          options: fetched.value,
          fetchedAt: fetched.fetchedAt,
          fromCache: false,
          loading: false,
          refreshing: false,
          clearFailure: true,
        ),
      );
    } on Object catch (error) {
      final failure = classifyIncidentFailure(mapApiFailure(error));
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
