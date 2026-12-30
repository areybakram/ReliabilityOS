import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/app_clock.dart';
import '../../../core/domain/severity.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/incident_models.dart';
import '../domain/incident_repository.dart';
import 'incidents_providers.dart';

final class IncidentDetailArgs {
  const IncidentDetailArgs({
    required this.orgId,
    required this.incidentId,
    required this.actor,
  });

  final String orgId;
  final String incidentId;
  final IncidentActor actor;

  @override
  bool operator ==(Object other) {
    return other is IncidentDetailArgs &&
        other.orgId == orgId &&
        other.incidentId == incidentId &&
        other.actor.orgId == actor.orgId &&
        other.actor.userId == actor.userId &&
        other.actor.canRespond == actor.canRespond;
  }

  @override
  int get hashCode => Object.hash(
    orgId,
    incidentId,
    actor.orgId,
    actor.userId,
    actor.canRespond,
  );
}

final class IncidentDetailState {
  const IncidentDetailState({
    this.detail,
    this.fetchedAt,
    this.fromCache = false,
    this.loading = false,
    this.refreshing = false,
    this.failure,
    this.pendingAck,
    this.acknowledging = false,
    this.actionRunning = false,
    this.actionFailure,
    this.conflictCurrent,
  });

  final IncidentDetail? detail;
  final DateTime? fetchedAt;
  final bool fromCache;
  final bool loading;
  final bool refreshing;
  final IncidentFailureKind? failure;
  final PendingAcknowledgement? pendingAck;
  final bool acknowledging;
  final bool actionRunning;
  final IncidentFailureKind? actionFailure;
  final IncidentActionState? conflictCurrent;

  bool get hasData => detail != null;

  bool get canAcknowledge =>
      detail != null &&
      !detail!.isAcknowledged &&
      detail!.status != IncidentStatus.resolved;

  IncidentDetailState copyWith({
    IncidentDetail? detail,
    DateTime? fetchedAt,
    bool? fromCache,
    bool? loading,
    bool? refreshing,
    IncidentFailureKind? failure,
    bool clearFailure = false,
    PendingAcknowledgement? pendingAck,
    bool clearPendingAck = false,
    bool? acknowledging,
    bool? actionRunning,
    IncidentFailureKind? actionFailure,
    bool clearActionFailure = false,
    IncidentActionState? conflictCurrent,
    bool clearConflict = false,
  }) {
    return IncidentDetailState(
      detail: detail ?? this.detail,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      fromCache: fromCache ?? this.fromCache,
      loading: loading ?? this.loading,
      refreshing: refreshing ?? this.refreshing,
      failure: clearFailure ? null : (failure ?? this.failure),
      pendingAck: clearPendingAck ? null : (pendingAck ?? this.pendingAck),
      acknowledging: acknowledging ?? this.acknowledging,
      actionRunning: actionRunning ?? this.actionRunning,
      actionFailure: clearActionFailure
          ? null
          : (actionFailure ?? this.actionFailure),
      conflictCurrent: clearConflict
          ? null
          : (conflictCurrent ?? this.conflictCurrent),
    );
  }
}

final class _Outcome<T> {
  const _Outcome({
    this.value,
    this.failure,
    this.conflict,
    this.timedOut = false,
  });

  final T? value;
  final IncidentFailureKind? failure;
  final IncidentVersionConflict? conflict;
  final bool timedOut;
}

final incidentDetailProvider =
    AsyncNotifierProvider.family<
      IncidentDetailController,
      IncidentDetailState,
      IncidentDetailArgs
    >(IncidentDetailController.new);

class IncidentDetailController extends AsyncNotifier<IncidentDetailState> {
  IncidentDetailController(this.args);

  final IncidentDetailArgs args;
  late IncidentRepository _repository;
  late AppClock _clock;
  late IdempotencyKeyGenerator _keys;

  @override
  Future<IncidentDetailState> build() async {
    _repository = ref.watch(incidentRepositoryProvider);
    _clock = ref.watch(incidentClockProvider);
    _keys = ref.watch(idempotencyKeyGeneratorProvider);
    final cached = await _repository.readIncidentDetail(
      orgId: args.orgId,
      incidentId: args.incidentId,
    );
    final pending = await _repository.findPendingAck(
      orgId: args.orgId,
      userId: args.actor.userId,
      incidentId: args.incidentId,
    );
    return IncidentDetailState(
      detail: cached?.value,
      fetchedAt: cached?.fetchedAt,
      fromCache: cached != null,
      loading: cached == null,
      refreshing: cached != null,
      pendingAck: pending,
    );
  }

  IncidentDetailState get _current =>
      state.value ?? const IncidentDetailState(loading: true);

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
      final fetched = await _repository.fetchIncidentDetail(
        orgId: args.orgId,
        incidentId: args.incidentId,
      );
      final currentDetail = _current.detail;
      final accept =
          currentDetail == null ||
          fetched.value.version >= currentDetail.version;
      state = AsyncData(
        _current.copyWith(
          detail: accept ? fetched.value : currentDetail,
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
        _current.copyWith(
          loading: false,
          refreshing: false,
          fromCache: _current.hasData,
          failure: failure,
        ),
      );
    }
  }

  Future<IncidentFailureKind?> acknowledge() async {
    final current = _current;
    if (current.pendingAck != null) {
      return flushPendingAck();
    }
    final detail = current.detail;
    if (detail == null) {
      return IncidentFailureKind.unknown;
    }
    if (!args.actor.canRespond) {
      return IncidentFailureKind.forbidden;
    }
    if (detail.status == IncidentStatus.resolved) {
      return IncidentFailureKind.validation;
    }
    if (detail.isAcknowledged) {
      return null;
    }
    if (current.acknowledging || current.actionRunning) {
      return null;
    }
    state = AsyncData(
      current.copyWith(
        acknowledging: true,
        clearActionFailure: true,
        clearConflict: true,
      ),
    );
    final key = _keys.next();
    try {
      try {
        final action = await _repository.acknowledgeIncident(
          orgId: args.orgId,
          incidentId: args.incidentId,
          incidentVersion: detail.version,
          idempotencyKey: key,
        );
        await _applyAction(action, clearPending: true);
        return null;
      } on IncidentVersionConflict catch (conflict) {
        await _handleConflict(conflict, clearPending: true);
        return IncidentFailureKind.versionConflict;
      } on Object catch (error) {
        final failure = mapApiFailure(error);
        if (failure.isTimeout) {
          return await _retryAckAfterTimeout(detail, key);
        }
        if (failure.isOffline) {
          return await _queueAckAndReturn(detail, key);
        }
        final kind = classifyIncidentFailure(failure);
        state = AsyncData(_current.copyWith(actionFailure: kind));
        return kind;
      }
    } finally {
      state = AsyncData(_current.copyWith(acknowledging: false));
    }
  }

  Future<IncidentFailureKind?> _retryAckAfterTimeout(
    IncidentDetail detail,
    String key,
  ) async {
    try {
      final action = await _repository.acknowledgeIncident(
        orgId: args.orgId,
        incidentId: args.incidentId,
        incidentVersion: detail.version,
        idempotencyKey: key,
      );
      await _applyAction(action, clearPending: true);
      return null;
    } on IncidentVersionConflict catch (conflict) {
      await _handleConflict(conflict, clearPending: true);
      return IncidentFailureKind.versionConflict;
    } on Object catch (error) {
      final failure = mapApiFailure(error);
      try {
        final fetched = await _repository.fetchIncidentDetail(
          orgId: args.orgId,
          incidentId: args.incidentId,
        );
        state = AsyncData(
          _current.copyWith(
            detail: fetched.value,
            fetchedAt: fetched.fetchedAt,
            fromCache: false,
            clearFailure: true,
            clearPendingAck: fetched.value.isAcknowledged,
          ),
        );
        if (fetched.value.isAcknowledged) {
          await _repository.removePendingAck(
            orgId: args.orgId,
            userId: args.actor.userId,
            incidentId: args.incidentId,
          );
          return null;
        }
        final kind = classifyIncidentFailure(failure);
        state = AsyncData(_current.copyWith(actionFailure: kind));
        return kind;
      } on Object {
        return await _queueAckAndReturn(detail, key);
      }
    }
  }

  Future<IncidentFailureKind?> _queueAckAndReturn(
    IncidentDetail detail,
    String key,
  ) async {
    final pending = PendingAcknowledgement(
      orgId: args.orgId,
      userId: args.actor.userId,
      incidentId: args.incidentId,
      incidentVersion: detail.version,
      idempotencyKey: key,
      createdAt: _clock.now(),
    );
    await _repository.enqueuePendingAck(pending);
    state = AsyncData(
      _current.copyWith(
        pendingAck: pending,
        actionFailure: IncidentFailureKind.offline,
      ),
    );
    return IncidentFailureKind.offline;
  }

  Future<IncidentFailureKind?> flushPendingAck() async {
    final current = _current;
    final pending = current.pendingAck;
    if (pending == null) {
      return null;
    }
    if (current.acknowledging || current.actionRunning) {
      return null;
    }
    if (!args.actor.canRespond) {
      return IncidentFailureKind.forbidden;
    }
    state = AsyncData(
      current.copyWith(
        acknowledging: true,
        clearActionFailure: true,
        clearConflict: true,
      ),
    );
    try {
      try {
        final action = await _repository.acknowledgeIncident(
          orgId: pending.orgId,
          incidentId: pending.incidentId,
          incidentVersion: pending.incidentVersion,
          idempotencyKey: pending.idempotencyKey,
        );
        await _applyAction(action, clearPending: true);
        return null;
      } on IncidentVersionConflict catch (conflict) {
        await _handleConflict(conflict, clearPending: true);
        return IncidentFailureKind.versionConflict;
      } on Object catch (error) {
        final failure = mapApiFailure(error);
        final kind = classifyIncidentFailure(failure);
        if (kind == IncidentFailureKind.forbidden ||
            kind == IncidentFailureKind.accessRemoved ||
            kind == IncidentFailureKind.notFound) {
          await _repository.removePendingAck(
            orgId: pending.orgId,
            userId: args.actor.userId,
            incidentId: args.incidentId,
          );
          state = AsyncData(
            _current.copyWith(clearPendingAck: true, actionFailure: kind),
          );
        } else {
          state = AsyncData(_current.copyWith(actionFailure: kind));
        }
        return kind;
      }
    } finally {
      state = AsyncData(_current.copyWith(acknowledging: false));
    }
  }

  Future<IncidentFailureKind?> assign(String assigneeUserId) {
    return _mutate(
      (version, key) => _repository.assignIncident(
        orgId: args.orgId,
        incidentId: args.incidentId,
        incidentVersion: version,
        idempotencyKey: key,
        assigneeUserId: assigneeUserId,
      ),
    );
  }

  Future<IncidentFailureKind?> changeSeverity(Severity severity) {
    return _mutate(
      (version, key) => _repository.changeSeverity(
        orgId: args.orgId,
        incidentId: args.incidentId,
        incidentVersion: version,
        idempotencyKey: key,
        severityName: severity.wireName,
      ),
    );
  }

  Future<IncidentFailureKind?> addNote(String note) {
    return _mutate(
      (version, key) => _repository.addNote(
        orgId: args.orgId,
        incidentId: args.incidentId,
        incidentVersion: version,
        idempotencyKey: key,
        note: note,
      ),
    );
  }

  Future<IncidentFailureKind?> upsertResponder(
    String userId,
    ResponderRole role,
  ) {
    return _mutate(
      (version, key) => _repository.upsertResponder(
        orgId: args.orgId,
        incidentId: args.incidentId,
        incidentVersion: version,
        idempotencyKey: key,
        userId: userId,
        roleName: role.wireName,
      ),
    );
  }

  Future<IncidentFailureKind?> resolve({String? note}) {
    return _mutate(
      (version, key) => _repository.resolveIncident(
        orgId: args.orgId,
        incidentId: args.incidentId,
        incidentVersion: version,
        idempotencyKey: key,
        note: note,
      ),
    );
  }

  Future<IncidentFailureKind?> reopen({String? note}) {
    return _mutate(
      (version, key) => _repository.reopenIncident(
        orgId: args.orgId,
        incidentId: args.incidentId,
        incidentVersion: version,
        idempotencyKey: key,
        note: note,
      ),
    );
  }

  Future<IncidentFailureKind?> mergeDuplicate(
    String duplicateIncidentId,
  ) async {
    final current = _current;
    final detail = current.detail;
    if (detail == null) {
      return IncidentFailureKind.unknown;
    }
    if (!args.actor.canRespond) {
      return IncidentFailureKind.forbidden;
    }
    if (current.actionRunning || current.acknowledging) {
      return IncidentFailureKind.unknown;
    }
    state = AsyncData(
      current.copyWith(
        actionRunning: true,
        clearActionFailure: true,
        clearConflict: true,
      ),
    );
    try {
      final outcome = await _runWithRetry(
        (key) => _repository.mergeDuplicate(
          orgId: args.orgId,
          incidentId: args.incidentId,
          incidentVersion: detail.version,
          idempotencyKey: key,
          duplicateIncidentId: duplicateIncidentId,
        ),
      );
      if (outcome.conflict != null) {
        final kind = await _handleConflict(outcome.conflict!);
        return kind;
      }
      if (outcome.value != null) {
        await _applyAction(outcome.value!.survivingIncident);
        return null;
      }
      final kind = outcome.failure ?? IncidentFailureKind.unknown;
      if (outcome.timedOut) {
        await refresh();
      }
      state = AsyncData(_current.copyWith(actionFailure: kind));
      return kind;
    } finally {
      state = AsyncData(_current.copyWith(actionRunning: false));
    }
  }

  Future<IncidentFailureKind?> _mutate(
    Future<IncidentActionState> Function(int version, String key) call,
  ) async {
    final current = _current;
    final detail = current.detail;
    if (detail == null) {
      return IncidentFailureKind.unknown;
    }
    if (!args.actor.canRespond) {
      return IncidentFailureKind.forbidden;
    }
    if (current.actionRunning || current.acknowledging) {
      return IncidentFailureKind.unknown;
    }
    state = AsyncData(
      current.copyWith(
        actionRunning: true,
        clearActionFailure: true,
        clearConflict: true,
      ),
    );
    try {
      final outcome = await _runWithRetry((key) => call(detail.version, key));
      if (outcome.conflict != null) {
        return await _handleConflict(outcome.conflict!);
      }
      if (outcome.value != null) {
        await _applyAction(outcome.value!);
        return null;
      }
      final kind = outcome.failure ?? IncidentFailureKind.unknown;
      if (outcome.timedOut) {
        await refresh();
      }
      state = AsyncData(_current.copyWith(actionFailure: kind));
      return kind;
    } finally {
      state = AsyncData(_current.copyWith(actionRunning: false));
    }
  }

  Future<_Outcome<T>> _runWithRetry<T>(
    Future<T> Function(String key) call,
  ) async {
    final key = _keys.next();
    try {
      return _Outcome<T>(value: await call(key));
    } on IncidentVersionConflict catch (conflict) {
      return _Outcome<T>(conflict: conflict);
    } on Object catch (error) {
      final failure = mapApiFailure(error);
      if (failure.isTimeout) {
        try {
          return _Outcome<T>(value: await call(key));
        } on IncidentVersionConflict catch (conflict) {
          return _Outcome<T>(conflict: conflict);
        } on Object catch (retryError) {
          final retryFailure = mapApiFailure(retryError);
          return _Outcome<T>(
            failure: classifyIncidentFailure(retryFailure),
            timedOut: true,
          );
        }
      }
      return _Outcome<T>(failure: classifyIncidentFailure(failure));
    }
  }

  Future<void> _applyAction(
    IncidentActionState action, {
    bool clearPending = false,
  }) async {
    final current = _current;
    if (clearPending) {
      await _repository.removePendingAck(
        orgId: args.orgId,
        userId: args.actor.userId,
        incidentId: args.incidentId,
      );
    }
    final detail = current.detail;
    state = AsyncData(
      current.copyWith(
        detail: detail?.withActionState(action),
        fromCache: false,
        clearActionFailure: true,
        clearConflict: true,
        clearPendingAck: clearPending,
      ),
    );
    await refresh();
  }

  Future<IncidentFailureKind> _handleConflict(
    IncidentVersionConflict conflict, {
    bool clearPending = false,
  }) async {
    if (clearPending) {
      await _repository.removePendingAck(
        orgId: args.orgId,
        userId: args.actor.userId,
        incidentId: args.incidentId,
      );
    }
    state = AsyncData(
      _current.copyWith(
        conflictCurrent: conflict.current,
        clearPendingAck: clearPending,
        actionFailure: IncidentFailureKind.versionConflict,
      ),
    );
    await refresh();
    return IncidentFailureKind.versionConflict;
  }

  DateTime now() => _clock.now();
}
