import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/app_clock.dart';
import '../../../core/domain/severity.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/incident_models.dart';
import '../domain/incident_repository.dart';
import 'incidents_providers.dart';

final class IncidentListArgs {
  const IncidentListArgs({required this.orgId, required this.filter});

  final String orgId;
  final IncidentListFilter filter;

  @override
  bool operator ==(Object other) {
    return other is IncidentListArgs &&
        other.orgId == orgId &&
        _sameList(other.filter.statuses, filter.statuses) &&
        _sameSeverities(other.filter.severities, filter.severities) &&
        other.filter.serviceId == filter.serviceId &&
        other.filter.clientId == filter.clientId &&
        other.filter.query == filter.query;
  }

  @override
  int get hashCode => Object.hash(
    orgId,
    Object.hashAll(filter.statuses),
    Object.hashAll(filter.severities),
    filter.serviceId,
    filter.clientId,
    filter.query,
  );
}

bool _sameList(List<IncidentStatus> a, List<IncidentStatus> b) {
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}

bool _sameSeverities(List<Severity> a, List<Severity> b) {
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}

final class IncidentListState {
  const IncidentListState({
    required this.filter,
    this.page,
    this.fetchedAt,
    this.fromCache = false,
    this.loading = false,
    this.refreshing = false,
    this.loadingMore = false,
    this.failure,
  });

  final IncidentListFilter filter;
  final IncidentPage? page;
  final DateTime? fetchedAt;
  final bool fromCache;
  final bool loading;
  final bool refreshing;
  final bool loadingMore;
  final IncidentFailureKind? failure;

  bool get hasData => page != null;

  IncidentListState copyWith({
    IncidentPage? page,
    DateTime? fetchedAt,
    bool? fromCache,
    bool? loading,
    bool? refreshing,
    bool? loadingMore,
    IncidentFailureKind? failure,
    bool clearFailure = false,
  }) {
    return IncidentListState(
      filter: filter,
      page: page ?? this.page,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      fromCache: fromCache ?? this.fromCache,
      loading: loading ?? this.loading,
      refreshing: refreshing ?? this.refreshing,
      loadingMore: loadingMore ?? this.loadingMore,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

final incidentListProvider =
    AsyncNotifierProvider.family<
      IncidentListController,
      IncidentListState,
      IncidentListArgs
    >(IncidentListController.new);

class IncidentListController extends AsyncNotifier<IncidentListState> {
  IncidentListController(this.args);

  final IncidentListArgs args;
  late IncidentRepository _repository;
  late AppClock _clock;

  @override
  Future<IncidentListState> build() async {
    _repository = ref.watch(incidentRepositoryProvider);
    _clock = ref.watch(incidentClockProvider);
    final cached = await _repository.readIncidentList(
      orgId: args.orgId,
      filter: args.filter,
      cursor: null,
    );
    if (cached == null) {
      return IncidentListState(filter: args.filter, loading: true);
    }
    return IncidentListState(
      filter: args.filter,
      page: cached.value,
      fetchedAt: cached.fetchedAt,
      fromCache: true,
      refreshing: true,
    );
  }

  IncidentListState get _current =>
      state.value ?? IncidentListState(filter: args.filter, loading: true);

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
      final fetched = await _repository.fetchIncidentList(
        orgId: args.orgId,
        filter: args.filter,
        cursor: null,
      );
      state = AsyncData(
        current.copyWith(
          page: fetched.value,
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

  Future<void> loadMore() async {
    final current = _current;
    final page = current.page;
    final cursor = page?.nextCursor;
    if (page == null ||
        !page.hasMore ||
        cursor == null ||
        current.loadingMore) {
      return;
    }
    state = AsyncData(current.copyWith(loadingMore: true));
    try {
      final fetched = await _repository.fetchIncidentList(
        orgId: args.orgId,
        filter: args.filter,
        cursor: cursor,
      );
      state = AsyncData(
        current.copyWith(
          page: IncidentPage(
            serverNow: fetched.value.serverNow,
            items: [...page.items, ...fetched.value.items],
            hasMore: fetched.value.hasMore,
            nextCursor: fetched.value.nextCursor,
          ),
          fetchedAt: fetched.fetchedAt,
          fromCache: false,
          loadingMore: false,
          clearFailure: true,
        ),
      );
    } on Object catch (error) {
      final failure = classifyIncidentFailure(mapApiFailure(error));
      state = AsyncData(current.copyWith(loadingMore: false, failure: failure));
    }
  }

  DateTime now() => _clock.now();
}
