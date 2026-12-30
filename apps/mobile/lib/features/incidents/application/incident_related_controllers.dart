import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/app_clock.dart';
import '../../../core/domain/severity.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/incident_models.dart';
import '../domain/incident_repository.dart';
import 'incidents_providers.dart';

final class IncidentScopedArgs {
  const IncidentScopedArgs({required this.orgId, required this.incidentId});

  final String orgId;
  final String incidentId;

  @override
  bool operator ==(Object other) {
    return other is IncidentScopedArgs &&
        other.orgId == orgId &&
        other.incidentId == incidentId;
  }

  @override
  int get hashCode => Object.hash(orgId, incidentId);
}

final class IncidentTimelineState {
  const IncidentTimelineState({
    this.page,
    this.fetchedAt,
    this.fromCache = false,
    this.loading = false,
    this.refreshing = false,
    this.loadingMore = false,
    this.failure,
  });

  final TimelinePage? page;
  final DateTime? fetchedAt;
  final bool fromCache;
  final bool loading;
  final bool refreshing;
  final bool loadingMore;
  final IncidentFailureKind? failure;

  bool get hasData => page != null;

  IncidentTimelineState copyWith({
    TimelinePage? page,
    DateTime? fetchedAt,
    bool? fromCache,
    bool? loading,
    bool? refreshing,
    bool? loadingMore,
    IncidentFailureKind? failure,
    bool clearFailure = false,
  }) {
    return IncidentTimelineState(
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

final incidentTimelineProvider =
    AsyncNotifierProvider.family<
      IncidentTimelineController,
      IncidentTimelineState,
      IncidentScopedArgs
    >(IncidentTimelineController.new);

class IncidentTimelineController extends AsyncNotifier<IncidentTimelineState> {
  IncidentTimelineController(this.args);

  final IncidentScopedArgs args;
  late IncidentRepository _repository;
  late AppClock _clock;

  @override
  Future<IncidentTimelineState> build() async {
    _repository = ref.watch(incidentRepositoryProvider);
    _clock = ref.watch(incidentClockProvider);
    final cached = await _repository.readTimeline(
      orgId: args.orgId,
      incidentId: args.incidentId,
    );
    if (cached == null) {
      return const IncidentTimelineState(loading: true);
    }
    return IncidentTimelineState(
      page: cached.value,
      fetchedAt: cached.fetchedAt,
      fromCache: true,
      refreshing: true,
    );
  }

  IncidentTimelineState get _current =>
      state.value ?? const IncidentTimelineState(loading: true);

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
      final fetched = await _repository.fetchTimeline(
        orgId: args.orgId,
        incidentId: args.incidentId,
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
      final fetched = await _repository.fetchTimeline(
        orgId: args.orgId,
        incidentId: args.incidentId,
        cursor: cursor,
      );
      state = AsyncData(
        current.copyWith(
          page: TimelinePage(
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

final class IncidentRespondersState {
  const IncidentRespondersState({
    this.view,
    this.fetchedAt,
    this.fromCache = false,
    this.loading = false,
    this.refreshing = false,
    this.failure,
  });

  final RespondersView? view;
  final DateTime? fetchedAt;
  final bool fromCache;
  final bool loading;
  final bool refreshing;
  final IncidentFailureKind? failure;

  bool get hasData => view != null;

  IncidentRespondersState copyWith({
    RespondersView? view,
    DateTime? fetchedAt,
    bool? fromCache,
    bool? loading,
    bool? refreshing,
    IncidentFailureKind? failure,
    bool clearFailure = false,
  }) {
    return IncidentRespondersState(
      view: view ?? this.view,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      fromCache: fromCache ?? this.fromCache,
      loading: loading ?? this.loading,
      refreshing: refreshing ?? this.refreshing,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

final incidentRespondersProvider =
    AsyncNotifierProvider.family<
      IncidentRespondersController,
      IncidentRespondersState,
      IncidentScopedArgs
    >(IncidentRespondersController.new);

class IncidentRespondersController
    extends AsyncNotifier<IncidentRespondersState> {
  IncidentRespondersController(this.args);

  final IncidentScopedArgs args;
  late IncidentRepository _repository;
  late AppClock _clock;

  @override
  Future<IncidentRespondersState> build() async {
    _repository = ref.watch(incidentRepositoryProvider);
    _clock = ref.watch(incidentClockProvider);
    final cached = await _repository.readResponders(
      orgId: args.orgId,
      incidentId: args.incidentId,
    );
    if (cached == null) {
      return const IncidentRespondersState(loading: true);
    }
    return IncidentRespondersState(
      view: cached.value,
      fetchedAt: cached.fetchedAt,
      fromCache: true,
      refreshing: true,
    );
  }

  IncidentRespondersState get _current =>
      state.value ?? const IncidentRespondersState(loading: true);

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
      final fetched = await _repository.fetchResponders(
        orgId: args.orgId,
        incidentId: args.incidentId,
      );
      state = AsyncData(
        current.copyWith(
          view: fetched.value,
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

final class IncidentAlertsState {
  const IncidentAlertsState({
    this.page,
    this.series,
    this.fetchedAt,
    this.fromCache = false,
    this.loading = false,
    this.refreshing = false,
    this.loadingMore = false,
    this.failure,
  });

  final AlertPage? page;
  final AlertSeries? series;
  final DateTime? fetchedAt;
  final bool fromCache;
  final bool loading;
  final bool refreshing;
  final bool loadingMore;
  final IncidentFailureKind? failure;

  bool get hasData => page != null;

  IncidentAlertsState copyWith({
    AlertPage? page,
    AlertSeries? series,
    DateTime? fetchedAt,
    bool? fromCache,
    bool? loading,
    bool? refreshing,
    bool? loadingMore,
    IncidentFailureKind? failure,
    bool clearFailure = false,
  }) {
    return IncidentAlertsState(
      page: page ?? this.page,
      series: series ?? this.series,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      fromCache: fromCache ?? this.fromCache,
      loading: loading ?? this.loading,
      refreshing: refreshing ?? this.refreshing,
      loadingMore: loadingMore ?? this.loadingMore,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

final incidentAlertsProvider =
    AsyncNotifierProvider.family<
      IncidentAlertsController,
      IncidentAlertsState,
      IncidentScopedArgs
    >(IncidentAlertsController.new);

class IncidentAlertsController extends AsyncNotifier<IncidentAlertsState> {
  IncidentAlertsController(this.args);

  final IncidentScopedArgs args;
  late IncidentRepository _repository;
  late AppClock _clock;

  @override
  Future<IncidentAlertsState> build() async {
    _repository = ref.watch(incidentRepositoryProvider);
    _clock = ref.watch(incidentClockProvider);
    final cached = await _repository.readAlerts(
      orgId: args.orgId,
      incidentId: args.incidentId,
    );
    final cachedSeries = await _repository.readAlertSeries(
      orgId: args.orgId,
      incidentId: args.incidentId,
    );
    if (cached == null && cachedSeries == null) {
      return const IncidentAlertsState(loading: true);
    }
    return IncidentAlertsState(
      page: cached?.value,
      series: cachedSeries?.value,
      fetchedAt: cached?.fetchedAt ?? cachedSeries?.fetchedAt,
      fromCache: true,
      refreshing: true,
    );
  }

  IncidentAlertsState get _current =>
      state.value ?? const IncidentAlertsState(loading: true);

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
      final fetched = await _repository.fetchAlerts(
        orgId: args.orgId,
        incidentId: args.incidentId,
      );
      AlertSeries? series = current.series;
      try {
        final fetchedSeries = await _repository.fetchAlertSeries(
          orgId: args.orgId,
          incidentId: args.incidentId,
        );
        series = fetchedSeries.value;
      } on Object {
        series = current.series;
      }
      state = AsyncData(
        current.copyWith(
          page: fetched.value,
          series: series,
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
      final fetched = await _repository.fetchAlerts(
        orgId: args.orgId,
        incidentId: args.incidentId,
        cursor: cursor,
      );
      state = AsyncData(
        current.copyWith(
          page: AlertPage(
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

final class AlertDetailArgs {
  const AlertDetailArgs({
    required this.orgId,
    required this.incidentId,
    required this.alertId,
  });

  final String orgId;
  final String incidentId;
  final String alertId;

  @override
  bool operator ==(Object other) {
    return other is AlertDetailArgs &&
        other.orgId == orgId &&
        other.incidentId == incidentId &&
        other.alertId == alertId;
  }

  @override
  int get hashCode => Object.hash(orgId, incidentId, alertId);
}

final class AlertDetailState {
  const AlertDetailState({
    this.detail,
    this.fetchedAt,
    this.fromCache = false,
    this.loading = false,
    this.refreshing = false,
    this.failure,
  });

  final AlertDetail? detail;
  final DateTime? fetchedAt;
  final bool fromCache;
  final bool loading;
  final bool refreshing;
  final IncidentFailureKind? failure;

  bool get hasData => detail != null;

  AlertDetailState copyWith({
    AlertDetail? detail,
    DateTime? fetchedAt,
    bool? fromCache,
    bool? loading,
    bool? refreshing,
    IncidentFailureKind? failure,
    bool clearFailure = false,
  }) {
    return AlertDetailState(
      detail: detail ?? this.detail,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      fromCache: fromCache ?? this.fromCache,
      loading: loading ?? this.loading,
      refreshing: refreshing ?? this.refreshing,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

final alertDetailProvider =
    AsyncNotifierProvider.family<
      AlertDetailController,
      AlertDetailState,
      AlertDetailArgs
    >(AlertDetailController.new);

class AlertDetailController extends AsyncNotifier<AlertDetailState> {
  AlertDetailController(this.args);

  final AlertDetailArgs args;
  late IncidentRepository _repository;
  late AppClock _clock;

  @override
  Future<AlertDetailState> build() async {
    _repository = ref.watch(incidentRepositoryProvider);
    _clock = ref.watch(incidentClockProvider);
    final cached = await _repository.readAlertDetail(
      orgId: args.orgId,
      incidentId: args.incidentId,
      alertId: args.alertId,
    );
    if (cached == null) {
      return const AlertDetailState(loading: true);
    }
    return AlertDetailState(
      detail: cached.value,
      fetchedAt: cached.fetchedAt,
      fromCache: true,
      refreshing: true,
    );
  }

  AlertDetailState get _current =>
      state.value ?? const AlertDetailState(loading: true);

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
      final fetched = await _repository.fetchAlertDetail(
        orgId: args.orgId,
        incidentId: args.incidentId,
        alertId: args.alertId,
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

final class DeclareIncidentArgs {
  const DeclareIncidentArgs({required this.orgId, required this.actor});

  final String orgId;
  final IncidentActor actor;

  @override
  bool operator ==(Object other) {
    return other is DeclareIncidentArgs &&
        other.orgId == orgId &&
        other.actor.userId == actor.userId &&
        other.actor.orgId == actor.orgId &&
        other.actor.canDeclare == actor.canDeclare;
  }

  @override
  int get hashCode =>
      Object.hash(orgId, actor.userId, actor.orgId, actor.canDeclare);
}

final class DeclareIncidentState {
  const DeclareIncidentState({
    this.submitting = false,
    this.failure,
    this.created,
  });

  final bool submitting;
  final IncidentFailureKind? failure;
  final IncidentDetail? created;

  DeclareIncidentState copyWith({
    bool? submitting,
    IncidentFailureKind? failure,
    bool clearFailure = false,
    IncidentDetail? created,
  }) {
    return DeclareIncidentState(
      submitting: submitting ?? this.submitting,
      failure: clearFailure ? null : (failure ?? this.failure),
      created: created ?? this.created,
    );
  }
}

final declareIncidentProvider =
    AsyncNotifierProvider.family<
      DeclareIncidentController,
      DeclareIncidentState,
      DeclareIncidentArgs
    >(DeclareIncidentController.new);

class DeclareIncidentController extends AsyncNotifier<DeclareIncidentState> {
  DeclareIncidentController(this.args);

  final DeclareIncidentArgs args;
  late IncidentRepository _repository;
  late IdempotencyKeyGenerator _keys;
  late AppClock _clock;

  @override
  Future<DeclareIncidentState> build() async {
    _repository = ref.watch(incidentRepositoryProvider);
    _keys = ref.watch(idempotencyKeyGeneratorProvider);
    _clock = ref.watch(incidentClockProvider);
    return const DeclareIncidentState();
  }

  Future<IncidentFailureKind?> submit({
    required String title,
    required String serviceId,
    required Severity severity,
    required String description,
  }) async {
    if (!args.actor.canDeclare) {
      return IncidentFailureKind.forbidden;
    }
    if (state.value?.submitting == true) {
      return null;
    }
    state = AsyncData(
      (state.value ?? const DeclareIncidentState()).copyWith(
        submitting: true,
        clearFailure: true,
      ),
    );
    final key = _keys.next();
    try {
      final detail = await _declareWithRetry(
        key: key,
        title: title,
        serviceId: serviceId,
        severity: severity,
        description: description,
      );
      state = AsyncData(
        (state.value ?? const DeclareIncidentState()).copyWith(
          submitting: false,
          created: detail,
          clearFailure: true,
        ),
      );
      return null;
    } on Object catch (error) {
      final kind = classifyIncidentFailure(mapApiFailure(error));
      state = AsyncData(
        (state.value ?? const DeclareIncidentState()).copyWith(
          submitting: false,
          failure: kind,
        ),
      );
      return kind;
    }
  }

  Future<IncidentDetail> _declareWithRetry({
    required String key,
    required String title,
    required String serviceId,
    required Severity severity,
    required String description,
  }) async {
    try {
      return await _repository.declareIncident(
        orgId: args.orgId,
        title: title,
        serviceId: serviceId,
        severityName: severity.wireName,
        description: description,
        idempotencyKey: key,
      );
    } on Object catch (error) {
      final failure = mapApiFailure(error);
      if (!failure.isTimeout) {
        rethrow;
      }
      return _repository.declareIncident(
        orgId: args.orgId,
        title: title,
        serviceId: serviceId,
        severityName: severity.wireName,
        description: description,
        idempotencyKey: key,
      );
    }
  }

  DateTime now() => _clock.now();
}
