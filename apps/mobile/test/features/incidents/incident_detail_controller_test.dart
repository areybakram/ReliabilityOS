import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/core/domain/severity.dart';
import 'package:reliabilityos_mobile/features/incidents/application/incident_detail_controller.dart';
import 'package:reliabilityos_mobile/features/incidents/application/incident_list_controller.dart';
import 'package:reliabilityos_mobile/features/incidents/application/incident_related_controllers.dart';
import 'package:reliabilityos_mobile/features/incidents/application/incidents_providers.dart';
import 'package:reliabilityos_mobile/features/incidents/domain/incident_models.dart';

import 'fakes.dart';

void main() {
  late FakeIncidentRepository repository;
  late FakeIncidentClock clock;
  late FakeIdempotencyKeyGenerator keys;
  late ProviderContainer container;

  final actor = const IncidentActor(
    orgId: incidentOrgId,
    userId: incidentUserId,
    userName: 'Sara Ahmed',
    canRespond: true,
    canDeclare: true,
  );
  final detailArgs = IncidentDetailArgs(
    orgId: incidentOrgId,
    incidentId: incidentId,
    actor: actor,
  );

  setUp(() {
    repository = FakeIncidentRepository();
    clock = FakeIncidentClock();
    keys = FakeIdempotencyKeyGenerator();
    container = ProviderContainer(
      overrides: [
        incidentRepositoryProvider.overrideWithValue(repository),
        incidentClockProvider.overrideWithValue(clock),
        idempotencyKeyGeneratorProvider.overrideWithValue(keys),
      ],
    );
    addTearDown(container.dispose);
  });

  IncidentDetailController detailController() =>
      container.read(incidentDetailProvider(detailArgs).notifier);

  IncidentDetailState detailState() =>
      container.read(incidentDetailProvider(detailArgs)).value!;

  Future<void> loadDetail(IncidentDetailArgs args) async {
    await container.read(incidentDetailProvider(args).future);
    await container.read(incidentDetailProvider(args).notifier).refresh();
  }

  test(
    'acknowledgement waits for server confirmation and refreshes detail',
    () async {
      await loadDetail(detailArgs);
      final completer = Completer<IncidentActionState>();
      repository.onAcknowledge = () => completer.future;

      final future = detailController().acknowledge();
      await pumpEventQueue();

      final pending = detailState();
      expect(pending.acknowledging, isTrue);
      expect(pending.detail?.isAcknowledged, isFalse);
      expect(pending.detail?.acknowledgedAt, isNull);

      completer.complete(acknowledgedState());
      final outcome = await future;

      expect(outcome, isNull);
      final state = detailState();
      expect(state.acknowledging, isFalse);
      expect(state.detail?.isAcknowledged, isTrue);
      expect(state.detail?.acknowledgedByName, 'Sara Ahmed');
      expect(repository.mutationVersions, [1]);
      expect(repository.acknowledgedKeys, ['key-1']);
      expect(repository.fetchDetailCalls, greaterThanOrEqualTo(1));
    },
  );

  test(
    'acknowledgement timeout retries once with the same idempotency key',
    () async {
      await loadDetail(detailArgs);
      var attempts = 0;
      repository.onAcknowledge = () async {
        attempts++;
        if (attempts == 1) {
          throw timeoutFailure();
        }
        return acknowledgedState();
      };

      final outcome = await detailController().acknowledge();
      expect(outcome, isNull);
      expect(repository.ackCalls, 2);
      expect(repository.acknowledgedKeys, ['key-1', 'key-1']);
      expect(keys.generated, ['key-1']);
      expect(detailState().detail?.isAcknowledged, isTrue);
    },
  );

  test(
    'offline acknowledgement is queued without showing acknowledged',
    () async {
      await loadDetail(detailArgs);
      repository.ackError = offlineFailure();

      final outcome = await detailController().acknowledge();

      expect(outcome, IncidentFailureKind.offline);
      final queued = detailState();
      expect(queued.detail?.isAcknowledged, isFalse);
      expect(queued.pendingAck, isNotNull);
      expect(queued.pendingAck?.idempotencyKey, 'key-1');
      expect(queued.pendingAck?.incidentVersion, 1);
      expect(repository.pending, hasLength(1));

      repository.ackError = null;
      final flushOutcome = await detailController().flushPendingAck();
      expect(flushOutcome, isNull);
      final flushed = detailState();
      expect(flushed.pendingAck, isNull);
      expect(flushed.detail?.isAcknowledged, isTrue);
      expect(repository.pending, isEmpty);
      expect(repository.acknowledgedKeys, ['key-1', 'key-1']);
    },
  );

  test('only acknowledgement may be queued offline', () async {
    await loadDetail(detailArgs);
    repository.assignError = offlineFailure();
    repository.noteError = offlineFailure();
    repository.severityError = offlineFailure();

    expect(
      await detailController().assign('user-2'),
      IncidentFailureKind.offline,
    );
    expect(
      await detailController().addNote('note'),
      IncidentFailureKind.offline,
    );
    expect(
      await detailController().changeSeverity(Severity.sev2),
      IncidentFailureKind.offline,
    );
    expect(detailState().pendingAck, isNull);
    expect(repository.pending, isEmpty);
    expect(repository.noteCalls, 1);
    expect(repository.noteCalls, 1);
  });

  test('version conflict refetches and exposes current state', () async {
    await loadDetail(detailArgs);
    final conflictState = IncidentActionState(
      id: incidentId,
      number: 214,
      title: 'Checkout payments failing',
      status: IncidentStatus.investigating,
      severity: Severity.sev2,
      version: 5,
      acknowledgedAt: DateTime.utc(2027, 1, 10, 10, 2),
      acknowledgedByName: 'Hamza Ali',
      updatedAt: DateTime.utc(2027, 1, 10, 10, 2),
      serverNow: DateTime.utc(2027, 1, 10, 10, 2),
    );
    repository.detail = sampleIncidentDetail(
      version: 5,
      severity: Severity.sev2,
      acknowledgedAt: DateTime.utc(2027, 1, 10, 10, 2),
      acknowledgedByName: 'Hamza Ali',
    );
    repository.ackError = IncidentVersionConflict(current: conflictState);

    final outcome = await detailController().acknowledge();

    expect(outcome, IncidentFailureKind.versionConflict);
    final state = detailState();
    expect(state.conflictCurrent?.version, 5);
    expect(state.detail?.version, 5);
    expect(state.acknowledging, isFalse);
    expect(repository.fetchDetailCalls, greaterThanOrEqualTo(2));
  });

  test('forbidden and observer actors cannot run actions', () async {
    final observer = const IncidentActor(
      orgId: incidentOrgId,
      userId: incidentUserId,
      userName: 'Sara Ahmed',
      canRespond: false,
      canDeclare: false,
    );
    final observerArgs = IncidentDetailArgs(
      orgId: incidentOrgId,
      incidentId: incidentId,
      actor: observer,
    );
    await loadDetail(observerArgs);
    final controller = container.read(
      incidentDetailProvider(observerArgs).notifier,
    );
    expect(await controller.acknowledge(), IncidentFailureKind.forbidden);
    expect(await controller.assign('user-2'), IncidentFailureKind.forbidden);
    expect(repository.ackCalls, 0);
    expect(repository.assignCalls, 0);
  });

  test(
    'non-acknowledge actions reuse key on timeout and pass versions',
    () async {
      await loadDetail(detailArgs);
      var attempts = 0;
      repository.onChangeSeverity = () async {
        attempts++;
        if (attempts == 1) {
          throw timeoutFailure();
        }
        return acknowledgedState(version: 2, severity: Severity.sev2);
      };

      final outcome = await detailController().changeSeverity(Severity.sev2);

      expect(outcome, isNull);
      expect(repository.severityCalls, 2);
      expect(repository.mutationKeys, ['key-1', 'key-1']);
      expect(repository.mutationVersions, [1, 1]);
      expect(repository.lastSeverityName, 'SEV2');
      expect(detailState().detail?.severity, Severity.sev2);
    },
  );

  test('resolve and reopen pass notes and update state', () async {
    await loadDetail(detailArgs);
    final outcome = await detailController().resolve(note: 'Rolled back');
    expect(outcome, isNull);
    expect(repository.lastResolveNote, 'Rolled back');
    expect(detailState().detail?.status, IncidentStatus.resolved);

    final reopened = await detailController().reopen(note: 'Still failing');
    expect(reopened, isNull);
    expect(repository.lastReopenNote, 'Still failing');
  });

  test('declare retries with the same idempotency key after timeout', () async {
    final declareArgs = DeclareIncidentArgs(orgId: incidentOrgId, actor: actor);
    await container.read(declareIncidentProvider(declareArgs).future);
    var attempts = 0;
    repository.onDeclare = () async {
      attempts++;
      if (attempts == 1) {
        throw timeoutFailure();
      }
      return sampleIncidentDetail();
    };

    final outcome = await container
        .read(declareIncidentProvider(declareArgs).notifier)
        .submit(
          title: 'Login emails not arriving',
          serviceId: 'service-1',
          severity: Severity.sev2,
          description: 'No sign-in emails since 01:40.',
        );

    expect(outcome, isNull);
    expect(repository.declareCalls, 2);
    expect(keys.generated, ['key-1']);
    expect(repository.lastDeclareIdempotencyKey, 'key-1');
    expect(
      container.read(declareIncidentProvider(declareArgs)).value?.created,
      isNotNull,
    );
  });

  test('incident list cache first and offline stale data', () async {
    const listArgs = IncidentListArgs(
      orgId: incidentOrgId,
      filter: IncidentListFilter(statuses: [IncidentStatus.triggered]),
    );
    repository.cachedPage = CachedIncidentValue(
      value: sampleIncidentPage(),
      fetchedAt: DateTime.utc(2027, 1, 10, 9, 55),
    );
    final initial = await container.read(incidentListProvider(listArgs).future);
    expect(initial.fromCache, isTrue);
    expect(initial.page?.items.first.title, 'Checkout payments failing');

    repository.fetchListError = offlineFailure();
    await container.read(incidentListProvider(listArgs).notifier).refresh();
    final state = container.read(incidentListProvider(listArgs)).value!;
    expect(state.failure, IncidentFailureKind.offline);
    expect(state.page, isNotNull);
    expect(state.fromCache, isTrue);
    expect(repository.lastFilter?.statuses, [IncidentStatus.triggered]);
  });

  test('incident detail is cached and scoped to the active actor', () async {
    repository.cachedDetail = CachedIncidentValue(
      value: sampleIncidentDetail(),
      fetchedAt: DateTime.utc(2027, 1, 10, 9, 55),
    );
    final initial = await container.read(
      incidentDetailProvider(detailArgs).future,
    );
    expect(initial.fromCache, isTrue);
    expect(initial.detail?.version, 1);
    expect(initial.loading, isFalse);
  });

  test('timeline and alerts controllers load cache then refresh', () async {
    const scoped = IncidentScopedArgs(
      orgId: incidentOrgId,
      incidentId: incidentId,
    );
    repository.cachedTimeline = CachedIncidentValue(
      value: sampleTimelinePage(),
      fetchedAt: DateTime.utc(2027, 1, 10, 9, 55),
    );
    await container.read(incidentTimelineProvider(scoped).future);
    await container.read(incidentTimelineProvider(scoped).notifier).refresh();
    expect(
      container.read(incidentTimelineProvider(scoped)).value?.fromCache,
      isFalse,
    );
    expect(
      container.read(incidentTimelineProvider(scoped)).value?.page?.items,
      hasLength(2),
    );

    repository.cachedAlerts = CachedIncidentValue(
      value: sampleAlertPage(),
      fetchedAt: DateTime.utc(2027, 1, 10, 9, 55),
    );
    await container.read(incidentAlertsProvider(scoped).future);
    await container.read(incidentAlertsProvider(scoped).notifier).refresh();
    final alerts = container.read(incidentAlertsProvider(scoped)).value!;
    expect(alerts.page?.items.first.title, 'HTTP 502 from payment gateway');
    expect(alerts.series?.total, 37);
  });
}
