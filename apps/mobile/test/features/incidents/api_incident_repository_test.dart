import 'dart:convert';
import 'dart:typed_data';

import 'package:api_contracts/api_contracts.dart' as api;
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/core/cache/app_database.dart';
import 'package:reliabilityos_mobile/core/cache/document_cache.dart';
import 'package:reliabilityos_mobile/core/cache/pending_ack_store.dart';
import 'package:reliabilityos_mobile/core/domain/severity.dart';
import 'package:reliabilityos_mobile/features/incidents/data/api_incident_repository.dart';
import 'package:reliabilityos_mobile/features/incidents/domain/incident_models.dart';

import 'fakes.dart';

class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter(this.handler);

  final ResponseBody Function(RequestOptions options) handler;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(Map<String, Object?> body, {int status = 200}) {
  return ResponseBody.fromString(
    jsonEncode(body),
    status,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

Map<String, Object?> _summaryJson({String id = incidentId}) {
  return {
    'id': id,
    'number': 214,
    'title': 'Checkout payments failing',
    'status': 'triggered',
    'severity': 'SEV1',
    'version': 1,
    'service': {'id': 'svc-1', 'name': 'payments-api'},
    'client': {'id': 'client-1', 'name': 'Kiryana Mart'},
    'environment': 'production',
    'createdAt': '2027-01-10T09:50:00.000Z',
    'acknowledgedAt': null,
    'resolvedAt': null,
    'assignee': null,
    'acknowledgedBy': null,
  };
}

Map<String, Object?> _detailJson({int version = 1}) {
  return {
    ..._summaryJson(),
    'version': version,
    'serverNow': '2027-01-10T10:00:00.000Z',
    'description': 'Gateway returns 502 after deploy.',
    'createdByType': 'alert',
    'createdBy': null,
    'commander': null,
    'mitigatedAt': null,
    'reopenedAt': null,
    'ackTarget': {
      'targetSeconds': 300,
      'deadlineAt': '2027-01-10T09:55:00.000Z',
      'completedAt': null,
      'met': null,
    },
    'resolveTarget': {
      'targetSeconds': 3600,
      'deadlineAt': '2027-01-10T10:50:00.000Z',
      'completedAt': null,
      'met': null,
    },
  };
}

Map<String, Object?> _actionStateJson({int version = 2}) {
  return {
    'id': incidentId,
    'number': 214,
    'title': 'Checkout payments failing',
    'status': 'investigating',
    'severity': 'SEV1',
    'version': version,
    'assignee': null,
    'acknowledgedAt': '2027-01-10T10:01:00.000Z',
    'acknowledgedBy': {'id': incidentUserId, 'fullName': 'Sara Ahmed'},
    'mitigatedAt': null,
    'resolvedAt': null,
    'updatedAt': '2027-01-10T10:01:00.000Z',
    'serverNow': '2027-01-10T10:01:00.000Z',
  };
}

Map<String, Object?> _mutationResultJson({int version = 2}) {
  return {
    'serverNow': '2027-01-10T10:01:00.000Z',
    'incident': _actionStateJson(version: version),
    'timelineEvent': null,
  };
}

void main() {
  late AppDatabase database;
  late DocumentCache cache;
  late PendingAckStore pending;
  late FakeIncidentClock clock;
  late _RecordingAdapter adapter;
  late ApiIncidentRepository repository;

  void setUpAdapter(ResponseBody Function(RequestOptions options) handler) {
    adapter = _RecordingAdapter(handler);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = adapter;
    final incidentsApi = api.IncidentsApi(dio, api.standardSerializers);
    repository = ApiIncidentRepository(incidentsApi, cache, pending, clock);
  }

  setUp(() {
    database = AppDatabase.memory();
    cache = DocumentCache(database);
    pending = PendingAckStore(database);
    clock = FakeIncidentClock();
    setUpAdapter((_) => _json({'unexpected': true}, status: 500));
  });

  tearDown(() async {
    await database.close();
  });

  test('lists incidents with filters and writes an org-scoped cache', () async {
    setUpAdapter(
      (_) => _json({
        'serverNow': '2027-01-10T10:00:00.000Z',
        'items': [_summaryJson()],
        'nextCursor': null,
        'hasMore': false,
      }),
    );
    const filter = IncidentListFilter(
      statuses: [IncidentStatus.triggered, IncidentStatus.investigating],
      severities: [Severity.sev1, Severity.sev2],
      serviceId: 'svc-1',
      clientId: 'client-1',
      query: 'checkout',
    );
    final fetched = await repository.fetchIncidentList(
      orgId: incidentOrgId,
      filter: filter,
    );
    expect(fetched.value.items.single.title, 'Checkout payments failing');
    final request = adapter.requests.single;
    expect(request.path, '/v1/orgs/$incidentOrgId/incidents');
    expect(request.queryParameters['q'], 'checkout');
    expect(request.queryParameters['serviceId'], 'svc-1');
    expect(request.queryParameters['clientId'], 'client-1');
    expect(request.queryParameters['status'].toString(), contains('triggered'));
    expect(request.queryParameters['severity'].toString(), contains('SEV1'));

    final cached = await repository.readIncidentList(
      orgId: incidentOrgId,
      filter: filter,
    );
    expect(cached?.value.items.single.id, incidentId);
    expect(cached?.fetchedAt.toUtc(), clock.now());

    final otherOrg = await repository.readIncidentList(
      orgId: 'org-other',
      filter: filter,
    );
    expect(otherOrg, isNull);
  });

  test('acknowledge sends If-Match and Idempotency-Key headers', () async {
    setUpAdapter((_) => _json(_mutationResultJson()));
    final action = await repository.acknowledgeIncident(
      orgId: incidentOrgId,
      incidentId: incidentId,
      incidentVersion: 1,
      idempotencyKey: 'mob_key_12345678',
    );
    expect(action.version, 2);
    expect(action.acknowledgedByName, 'Sara Ahmed');
    final request = adapter.requests.single;
    expect(
      request.path,
      '/v1/orgs/$incidentOrgId/incidents/$incidentId/acknowledge',
    );
    expect(request.method, 'POST');
    expect(request.headers['If-Match'], '1');
    expect(request.headers['Idempotency-Key'], 'mob_key_12345678');
  });

  test('version conflict 409 exposes details.current', () async {
    setUpAdapter(
      (_) => _json({
        'code': 'version_conflict',
        'message': 'Incident version changed',
        'details': {'current': _actionStateJson(version: 5)},
      }, status: 409),
    );

    await expectLater(
      repository.acknowledgeIncident(
        orgId: incidentOrgId,
        incidentId: incidentId,
        incidentVersion: 1,
        idempotencyKey: 'mob_key_12345678',
      ),
      throwsA(
        isA<IncidentVersionConflict>().having(
          (conflict) => conflict.current.version,
          'current version',
          5,
        ),
      ),
    );
  });

  test(
    'declare always sends pageOnCall false with an idempotency key',
    () async {
      setUpAdapter((_) => _json(_detailJson(), status: 201));
      final detail = await repository.declareIncident(
        orgId: incidentOrgId,
        title: 'Login emails not arriving',
        serviceId: 'svc-1',
        severityName: 'SEV2',
        description: 'No sign-in emails since 01:40.',
        idempotencyKey: 'mob_key_12345678',
      );
      expect(detail.number, 214);
      final request = adapter.requests.single;
      expect(request.path, '/v1/orgs/$incidentOrgId/incidents');
      expect(request.headers['Idempotency-Key'], 'mob_key_12345678');
      final body = request.data;
      expect(body, isA<Map<String, dynamic>>());
      final map = body as Map<String, dynamic>;
      expect(map['pageOnCall'], isFalse);
      expect(map['severity'], 'SEV2');
      expect(map['serviceId'], 'svc-1');
      expect(map['title'], 'Login emails not arriving');
    },
  );

  test('resolve sends optional note body and action state is mapped', () async {
    setUpAdapter((_) => _json(_mutationResultJson()));
    final state = await repository.resolveIncident(
      orgId: incidentOrgId,
      incidentId: incidentId,
      incidentVersion: 1,
      idempotencyKey: 'mob_key_12345678',
      note: 'Rolled back release 4.12.',
    );
    expect(state.version, 2);
    final request = adapter.requests.single;
    expect(
      request.path,
      '/v1/orgs/$incidentOrgId/incidents/$incidentId/resolve',
    );
    expect(request.headers['If-Match'], '1');
    final body = request.data as Map<String, dynamic>;
    expect(body['note'], 'Rolled back release 4.12.');
  });

  test('maps access_removed responses to an ApiFailure code', () async {
    setUpAdapter(
      (_) => _json({
        'code': 'access_removed',
        'message': 'You no longer have access',
      }, status: 403),
    );
    await expectLater(
      repository.fetchIncidentDetail(
        orgId: incidentOrgId,
        incidentId: incidentId,
      ),
      throwsA(
        isA<Object>().having(
          (error) => error.toString(),
          'toString',
          contains('access_removed'),
        ),
      ),
    );
  });

  test('pending acknowledgements are stored through the repository', () async {
    final record = PendingAcknowledgement(
      orgId: incidentOrgId,
      userId: incidentUserId,
      incidentId: incidentId,
      incidentVersion: 3,
      idempotencyKey: 'key-1',
      createdAt: clock.now(),
    );
    await repository.enqueuePendingAck(record);
    final found = await repository.findPendingAck(
      orgId: incidentOrgId,
      userId: incidentUserId,
      incidentId: incidentId,
    );
    expect(found?.incidentVersion, 3);
    expect(await repository.listPendingAcks(incidentUserId), hasLength(1));
    await repository.removePendingAck(
      orgId: incidentOrgId,
      userId: incidentUserId,
      incidentId: incidentId,
    );
    expect(
      await repository.findPendingAck(
        orgId: incidentOrgId,
        userId: incidentUserId,
        incidentId: incidentId,
      ),
      isNull,
    );
  });
}
