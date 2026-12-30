import 'package:reliabilityos_mobile/core/clock/app_clock.dart';
import 'package:reliabilityos_mobile/core/domain/severity.dart';
import 'package:reliabilityos_mobile/core/errors/api_failure.dart';
import 'package:reliabilityos_mobile/features/incidents/domain/incident_models.dart';
import 'package:reliabilityos_mobile/features/incidents/domain/incident_repository.dart';

final class FakeIncidentClock implements AppClock {
  FakeIncidentClock([DateTime? current])
    : current = current ?? DateTime.utc(2027, 1, 10, 10);

  DateTime current;

  @override
  DateTime now() => current;

  void advance(Duration duration) {
    current = current.add(duration);
  }
}

final class FakeIdempotencyKeyGenerator implements IdempotencyKeyGenerator {
  final List<String> generated = [];

  @override
  String next() {
    generated.add('key-${generated.length + 1}');
    return generated.last;
  }
}

final class FakeIncidentRepository implements IncidentRepository {
  final List<PendingAcknowledgement> pending = [];
  final List<String> acknowledgedKeys = [];
  final List<String> mutationKeys = [];
  final List<int> mutationVersions = [];

  CachedIncidentValue<IncidentPage>? cachedPage;
  IncidentPage page = sampleIncidentPage();
  CachedIncidentValue<IncidentPage>? cachedResolvedPage;
  CachedIncidentValue<IncidentFilterOptions>? cachedFilterOptions;
  IncidentFilterOptions filterOptions = sampleFilterOptions();
  CachedIncidentValue<IncidentDetail>? cachedDetail;
  IncidentDetail detail = sampleIncidentDetail();
  CachedIncidentValue<TimelinePage>? cachedTimeline;
  TimelinePage timeline = sampleTimelinePage();
  CachedIncidentValue<RespondersView>? cachedResponders;
  RespondersView responders = sampleRespondersView();
  CachedIncidentValue<AlertPage>? cachedAlerts;
  AlertPage alerts = sampleAlertPage();
  CachedIncidentValue<AlertSeries>? cachedAlertSeries;
  AlertSeries alertSeries = sampleAlertSeries();
  CachedIncidentValue<AlertDetail>? cachedAlertDetail;
  AlertDetail alertDetail = sampleAlertDetail();

  Object? fetchListError;
  Object? fetchDetailError;
  Object? fetchTimelineError;
  Object? fetchRespondersError;
  Object? fetchAlertsError;
  Object? fetchAlertDetailError;
  Object? declareError;
  int declareAttempts = 0;
  Future<IncidentDetail> Function()? onDeclare;
  Object? ackError;
  Object? assignError;
  Object? severityError;
  Object? noteError;
  Object? mergeError;
  Object? resolveError;
  Object? reopenError;
  Object? responderUpsertError;

  int fetchListCalls = 0;
  int fetchDetailCalls = 0;
  int fetchTimelineCalls = 0;
  int fetchRespondersCalls = 0;
  int fetchAlertsCalls = 0;
  int ackCalls = 0;
  int assignCalls = 0;
  int severityCalls = 0;
  int noteCalls = 0;
  int mergeCalls = 0;
  int resolveCalls = 0;
  int reopenCalls = 0;
  int responderUpsertCalls = 0;
  int declareCalls = 0;
  String? lastDeclareSeverity;
  String? lastDeclareIdempotencyKey;
  String? lastNote;
  String? lastResolveNote;
  String? lastReopenNote;
  String? lastAssigneeUserId;
  String? lastSeverityName;
  String? lastMergeDuplicateId;
  String? lastResponderUserId;
  String? lastResponderRole;
  IncidentListFilter? lastFilter;

  /// Optional hooks that run before the default response. Throw to simulate
  /// server behaviour such as a version conflict or timeout.
  Future<IncidentActionState> Function()? onAcknowledge;
  Future<IncidentActionState> Function()? onAssign;
  Future<IncidentActionState> Function()? onChangeSeverity;
  Future<IncidentActionState> Function()? onAddNote;
  Future<IncidentActionState> Function()? onResolve;
  Future<IncidentActionState> Function()? onReopen;
  Future<IncidentActionState> Function()? onUpsertResponder;
  Future<MergeOutcome> Function()? onMerge;

  @override
  Future<CachedIncidentValue<IncidentPage>?> readIncidentList({
    required String orgId,
    required IncidentListFilter filter,
    String? cursor,
  }) async {
    if (filter.statuses.length == 1 &&
        filter.statuses.first == IncidentStatus.resolved) {
      return cachedResolvedPage;
    }
    return cachedPage;
  }

  @override
  Future<CachedIncidentValue<IncidentPage>> fetchIncidentList({
    required String orgId,
    required IncidentListFilter filter,
    String? cursor,
  }) async {
    fetchListCalls++;
    lastFilter = filter;
    final error = fetchListError;
    if (error != null) {
      throw error;
    }
    return CachedIncidentValue(
      value: page,
      fetchedAt: DateTime.utc(2027, 1, 10, 10),
    );
  }

  @override
  Future<CachedIncidentValue<IncidentFilterOptions>?> readFilterOptions({
    required String orgId,
  }) async {
    return cachedFilterOptions;
  }

  @override
  Future<CachedIncidentValue<IncidentFilterOptions>> fetchFilterOptions({
    required String orgId,
  }) async {
    return CachedIncidentValue(
      value: filterOptions,
      fetchedAt: DateTime.utc(2027, 1, 10, 10),
    );
  }

  @override
  Future<CachedIncidentValue<IncidentDetail>?> readIncidentDetail({
    required String orgId,
    required String incidentId,
  }) async {
    return cachedDetail;
  }

  @override
  Future<CachedIncidentValue<IncidentDetail>> fetchIncidentDetail({
    required String orgId,
    required String incidentId,
  }) async {
    fetchDetailCalls++;
    final error = fetchDetailError;
    if (error != null) {
      throw error;
    }
    return CachedIncidentValue(
      value: detail,
      fetchedAt: DateTime.utc(2027, 1, 10, 10),
    );
  }

  @override
  Future<CachedIncidentValue<TimelinePage>?> readTimeline({
    required String orgId,
    required String incidentId,
  }) async {
    return cachedTimeline;
  }

  @override
  Future<CachedIncidentValue<TimelinePage>> fetchTimeline({
    required String orgId,
    required String incidentId,
    String? cursor,
  }) async {
    fetchTimelineCalls++;
    final error = fetchTimelineError;
    if (error != null) {
      throw error;
    }
    return CachedIncidentValue(
      value: timeline,
      fetchedAt: DateTime.utc(2027, 1, 10, 10),
    );
  }

  @override
  Future<CachedIncidentValue<RespondersView>?> readResponders({
    required String orgId,
    required String incidentId,
  }) async {
    return cachedResponders;
  }

  @override
  Future<CachedIncidentValue<RespondersView>> fetchResponders({
    required String orgId,
    required String incidentId,
  }) async {
    fetchRespondersCalls++;
    final error = fetchRespondersError;
    if (error != null) {
      throw error;
    }
    return CachedIncidentValue(
      value: responders,
      fetchedAt: DateTime.utc(2027, 1, 10, 10),
    );
  }

  @override
  Future<CachedIncidentValue<AlertPage>?> readAlerts({
    required String orgId,
    required String incidentId,
  }) async {
    return cachedAlerts;
  }

  @override
  Future<CachedIncidentValue<AlertPage>> fetchAlerts({
    required String orgId,
    required String incidentId,
    String? cursor,
  }) async {
    fetchAlertsCalls++;
    final error = fetchAlertsError;
    if (error != null) {
      throw error;
    }
    return CachedIncidentValue(
      value: alerts,
      fetchedAt: DateTime.utc(2027, 1, 10, 10),
    );
  }

  @override
  Future<CachedIncidentValue<AlertSeries>?> readAlertSeries({
    required String orgId,
    required String incidentId,
  }) async {
    return cachedAlertSeries;
  }

  @override
  Future<CachedIncidentValue<AlertSeries>> fetchAlertSeries({
    required String orgId,
    required String incidentId,
    DateTime? from,
    DateTime? to,
  }) async {
    return CachedIncidentValue(
      value: alertSeries,
      fetchedAt: DateTime.utc(2027, 1, 10, 10),
    );
  }

  @override
  Future<CachedIncidentValue<AlertDetail>?> readAlertDetail({
    required String orgId,
    required String incidentId,
    required String alertId,
  }) async {
    return cachedAlertDetail;
  }

  @override
  Future<CachedIncidentValue<AlertDetail>> fetchAlertDetail({
    required String orgId,
    required String incidentId,
    required String alertId,
  }) async {
    final error = fetchAlertDetailError;
    if (error != null) {
      throw error;
    }
    return CachedIncidentValue(
      value: alertDetail,
      fetchedAt: DateTime.utc(2027, 1, 10, 10),
    );
  }

  @override
  Future<IncidentDetail> declareIncident({
    required String orgId,
    required String title,
    required String serviceId,
    required String severityName,
    required String description,
    required String idempotencyKey,
  }) async {
    declareCalls++;
    declareAttempts++;
    lastDeclareSeverity = severityName;
    lastDeclareIdempotencyKey = idempotencyKey;
    final hook = onDeclare;
    if (hook != null) {
      return hook();
    }
    final error = declareError;
    if (error != null) {
      throw error;
    }
    return detail;
  }

  @override
  Future<IncidentActionState> acknowledgeIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
  }) async {
    ackCalls++;
    acknowledgedKeys.add(idempotencyKey);
    mutationKeys.add(idempotencyKey);
    mutationVersions.add(incidentVersion);
    final hook = onAcknowledge;
    if (hook != null) {
      return hook();
    }
    final error = ackError;
    if (error != null) {
      throw error;
    }
    return acknowledgedState(version: incidentVersion + 1);
  }

  @override
  Future<IncidentActionState> assignIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String assigneeUserId,
  }) async {
    assignCalls++;
    lastAssigneeUserId = assigneeUserId;
    mutationKeys.add(idempotencyKey);
    mutationVersions.add(incidentVersion);
    final hook = onAssign;
    if (hook != null) {
      return hook();
    }
    final error = assignError;
    if (error != null) {
      throw error;
    }
    return acknowledgedState(version: incidentVersion + 1);
  }

  @override
  Future<IncidentActionState> changeSeverity({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String severityName,
  }) async {
    severityCalls++;
    lastSeverityName = severityName;
    mutationKeys.add(idempotencyKey);
    mutationVersions.add(incidentVersion);
    final hook = onChangeSeverity;
    if (hook != null) {
      return hook();
    }
    final error = severityError;
    if (error != null) {
      throw error;
    }
    return acknowledgedState(version: incidentVersion + 1);
  }

  @override
  Future<IncidentActionState> addNote({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String note,
  }) async {
    noteCalls++;
    lastNote = note;
    mutationKeys.add(idempotencyKey);
    mutationVersions.add(incidentVersion);
    final hook = onAddNote;
    if (hook != null) {
      return hook();
    }
    final error = noteError;
    if (error != null) {
      throw error;
    }
    return acknowledgedState(version: incidentVersion + 1);
  }

  @override
  Future<IncidentActionState> upsertResponder({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String userId,
    required String roleName,
  }) async {
    responderUpsertCalls++;
    lastResponderUserId = userId;
    lastResponderRole = roleName;
    mutationKeys.add(idempotencyKey);
    mutationVersions.add(incidentVersion);
    final hook = onUpsertResponder;
    if (hook != null) {
      return hook();
    }
    final error = responderUpsertError;
    if (error != null) {
      throw error;
    }
    return acknowledgedState(version: incidentVersion + 1);
  }

  @override
  Future<MergeOutcome> mergeDuplicate({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String duplicateIncidentId,
  }) async {
    mergeCalls++;
    lastMergeDuplicateId = duplicateIncidentId;
    mutationKeys.add(idempotencyKey);
    mutationVersions.add(incidentVersion);
    final hook = onMerge;
    if (hook != null) {
      return hook();
    }
    final error = mergeError;
    if (error != null) {
      throw error;
    }
    return MergeOutcome(
      survivingIncident: acknowledgedState(version: incidentVersion + 1),
      mergedIncidentId: duplicateIncidentId,
      mergedIncidentNumber: 215,
      serverNow: DateTime.utc(2027, 1, 10, 10),
    );
  }

  @override
  Future<IncidentActionState> resolveIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    String? note,
  }) async {
    resolveCalls++;
    lastResolveNote = note;
    mutationKeys.add(idempotencyKey);
    mutationVersions.add(incidentVersion);
    final hook = onResolve;
    if (hook != null) {
      return hook();
    }
    final error = resolveError;
    if (error != null) {
      throw error;
    }
    return resolvedState(version: incidentVersion + 1);
  }

  @override
  Future<IncidentActionState> reopenIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    String? note,
  }) async {
    reopenCalls++;
    lastReopenNote = note;
    mutationKeys.add(idempotencyKey);
    mutationVersions.add(incidentVersion);
    final hook = onReopen;
    if (hook != null) {
      return hook();
    }
    final error = reopenError;
    if (error != null) {
      throw error;
    }
    return acknowledgedState(version: incidentVersion + 1);
  }

  @override
  Future<void> enqueuePendingAck(PendingAcknowledgement record) async {
    pending.removeWhere(
      (item) =>
          item.orgId == record.orgId &&
          item.userId == record.userId &&
          item.incidentId == record.incidentId,
    );
    pending.add(record);
  }

  @override
  Future<PendingAcknowledgement?> findPendingAck({
    required String orgId,
    required String userId,
    required String incidentId,
  }) async {
    for (final item in pending) {
      if (item.orgId == orgId &&
          item.userId == userId &&
          item.incidentId == incidentId) {
        return item;
      }
    }
    return null;
  }

  @override
  Future<List<PendingAcknowledgement>> listPendingAcks(String userId) async {
    return pending
        .where((item) => item.userId == userId)
        .toList(growable: false);
  }

  @override
  Future<void> removePendingAck({
    required String orgId,
    required String userId,
    required String incidentId,
  }) async {
    pending.removeWhere(
      (item) =>
          item.orgId == orgId &&
          item.userId == userId &&
          item.incidentId == incidentId,
    );
  }
}

const incidentOrgId = '0198f2b0-0000-7000-8000-000000000101';
const incidentUserId = '0198f2b0-0000-7000-8000-000000000001';
const incidentId = '0198f2b0-0000-7000-8000-000000000501';
const incidentIdTwo = '0198f2b0-0000-7000-8000-000000000502';
const alertId = '0198f2b0-0000-7000-8000-000000000601';

IncidentSummary sampleIncidentSummary({
  String id = incidentId,
  int number = 214,
  String title = 'Checkout payments failing',
  IncidentStatus status = IncidentStatus.triggered,
  Severity severity = Severity.sev1,
}) {
  return IncidentSummary(
    id: id,
    number: number,
    title: title,
    status: status,
    severity: severity,
    version: 1,
    serviceId: '0198f2b0-0000-7000-8000-000000000201',
    serviceName: 'payments-api',
    clientId: '0198f2b0-0000-7000-8000-000000000301',
    clientName: 'Kiryana Mart',
    environment: 'production',
    createdAt: DateTime.utc(2027, 1, 10, 9, 50),
  );
}

IncidentPage sampleIncidentPage({List<IncidentSummary>? items}) {
  return IncidentPage(
    serverNow: DateTime.utc(2027, 1, 10, 10),
    items: items ?? [sampleIncidentSummary()],
    hasMore: false,
  );
}

IncidentDetail sampleIncidentDetail({
  String id = incidentId,
  int version = 1,
  IncidentStatus status = IncidentStatus.triggered,
  Severity severity = Severity.sev1,
  DateTime? acknowledgedAt,
  String? acknowledgedByName,
  DateTime? resolvedAt,
  bool? resolveMet,
}) {
  return IncidentDetail(
    id: id,
    number: 214,
    title: 'Checkout payments failing',
    status: status,
    severity: severity,
    version: version,
    serviceId: '0198f2b0-0000-7000-8000-000000000201',
    serviceName: 'payments-api',
    clientId: '0198f2b0-0000-7000-8000-000000000301',
    clientName: 'Kiryana Mart',
    environment: 'production',
    createdAt: DateTime.utc(2027, 1, 10, 9, 50),
    acknowledgedAt: acknowledgedAt,
    acknowledgedByName: acknowledgedByName,
    resolvedAt: resolvedAt,
    serverNow: DateTime.utc(2027, 1, 10, 10),
    description: 'Gateway returns 502 after deploy.',
    createdByType: 'alert',
    ackTarget: IncidentTargetClock(
      targetSeconds: 300,
      deadlineAt: DateTime.utc(2027, 1, 10, 9, 55),
      completedAt: acknowledgedAt,
      met: acknowledgedAt == null ? null : true,
    ),
    resolveTarget: IncidentTargetClock(
      targetSeconds: 3600,
      deadlineAt: DateTime.utc(2027, 1, 10, 10, 50),
      completedAt: resolvedAt,
      met: resolveMet,
    ),
  );
}

IncidentActionState acknowledgedState({
  int version = 2,
  IncidentStatus status = IncidentStatus.investigating,
  Severity severity = Severity.sev1,
  DateTime? resolvedAt,
}) {
  return IncidentActionState(
    id: incidentId,
    number: 214,
    title: 'Checkout payments failing',
    status: status,
    severity: severity,
    version: version,
    acknowledgedAt: DateTime.utc(2027, 1, 10, 10, 1),
    acknowledgedByName: 'Sara Ahmed',
    resolvedAt: resolvedAt,
    updatedAt: DateTime.utc(2027, 1, 10, 10, 1),
    serverNow: DateTime.utc(2027, 1, 10, 10, 1),
  );
}

IncidentActionState resolvedState({int version = 2}) {
  return IncidentActionState(
    id: incidentId,
    number: 214,
    title: 'Checkout payments failing',
    status: IncidentStatus.resolved,
    severity: Severity.sev1,
    version: version,
    acknowledgedAt: DateTime.utc(2027, 1, 10, 10, 1),
    acknowledgedByName: 'Sara Ahmed',
    resolvedAt: DateTime.utc(2027, 1, 10, 10, 20),
    updatedAt: DateTime.utc(2027, 1, 10, 10, 20),
    serverNow: DateTime.utc(2027, 1, 10, 10, 20),
  );
}

IncidentFilterOptions sampleFilterOptions() {
  return const IncidentFilterOptions(
    clients: [
      FilterClient(
        id: '0198f2b0-0000-7000-8000-000000000301',
        name: 'Kiryana Mart',
      ),
      FilterClient(
        id: '0198f2b0-0000-7000-8000-000000000302',
        name: 'Lumen Clinic',
      ),
    ],
    services: [
      FilterService(
        id: '0198f2b0-0000-7000-8000-000000000201',
        name: 'payments-api',
        clientId: '0198f2b0-0000-7000-8000-000000000301',
      ),
      FilterService(
        id: '0198f2b0-0000-7000-8000-000000000202',
        name: 'media-worker',
        clientId: '0198f2b0-0000-7000-8000-000000000302',
      ),
    ],
  );
}

TimelinePage sampleTimelinePage() {
  return TimelinePage(
    serverNow: DateTime.utc(2027, 1, 10, 10),
    items: [
      TimelineEvent(
        id: 'event-1',
        seq: 1,
        type: TimelineEventType.created,
        createdAt: DateTime.utc(2027, 1, 10, 9, 50),
        actor: const TimelineActor(type: TimelineActorType.provider),
      ),
      TimelineEvent(
        id: 'event-2',
        seq: 2,
        type: TimelineEventType.acknowledged,
        createdAt: DateTime.utc(2027, 1, 10, 10, 1),
        actor: const TimelineActor(
          type: TimelineActorType.user,
          userName: 'Sara Ahmed',
        ),
      ),
    ],
    hasMore: false,
  );
}

RespondersView sampleRespondersView() {
  return RespondersView(
    serverNow: DateTime.utc(2027, 1, 10, 10),
    incidentVersion: 1,
    items: [
      IncidentResponder(
        userId: incidentUserId,
        fullName: 'Sara Ahmed',
        role: ResponderRole.commander,
        joinedAt: DateTime.utc(2027, 1, 10, 9, 55),
      ),
    ],
  );
}

AlertPage sampleAlertPage() {
  return AlertPage(
    serverNow: DateTime.utc(2027, 1, 10, 10),
    items: [
      LinkedAlert(
        id: alertId,
        provider: 'Alertmanager',
        title: 'HTTP 502 from payment gateway',
        status: AlertStatus.firing,
        severity: Severity.sev1,
        count: 37,
        firstAt: DateTime.utc(2027, 1, 10, 9, 40),
        lastAt: DateTime.utc(2027, 1, 10, 9, 58),
      ),
    ],
    hasMore: false,
  );
}

AlertSeries sampleAlertSeries() {
  return AlertSeries(
    from: DateTime.utc(2027, 1, 10, 9),
    to: DateTime.utc(2027, 1, 10, 10),
    intervalSeconds: 300,
    total: 37,
    points: [
      TimePoint(at: DateTime.utc(2027, 1, 10, 9, 30), count: 4),
      TimePoint(at: DateTime.utc(2027, 1, 10, 9, 45), count: 12),
      TimePoint(at: DateTime.utc(2027, 1, 10, 10), count: 21),
    ],
  );
}

AlertDetail sampleAlertDetail() {
  return AlertDetail(
    id: alertId,
    provider: 'Alertmanager',
    title: 'HTTP 502 from payment gateway',
    status: AlertStatus.firing,
    severity: Severity.sev1,
    count: 37,
    firstAt: DateTime.utc(2027, 1, 10, 9, 40),
    lastAt: DateTime.utc(2027, 1, 10, 9, 58),
    description: 'Payment gateway returns 502.',
    serviceKey: 'payments-api',
    environment: 'production',
    labels: const {'route': '/checkout', 'code': '502'},
    sourceUrl: 'https://example.test/alerts/1',
    startedAt: DateTime.utc(2027, 1, 10, 9, 40),
    occurrences: sampleAlertSeries(),
  );
}

ApiFailure offlineFailure() =>
    const ApiFailure(code: 'network_error', message: 'Offline');
ApiFailure timeoutFailure() =>
    const ApiFailure(code: 'timeout', message: 'Timed out');
