import 'dart:convert';
import 'dart:typed_data';

import 'package:api_contracts/api_contracts.dart' as api;
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/core/cache/app_database.dart';
import 'package:reliabilityos_mobile/core/cache/document_cache.dart';
import 'package:reliabilityos_mobile/core/domain/severity.dart';
import 'package:reliabilityos_mobile/core/errors/api_failure.dart';
import 'package:reliabilityos_mobile/features/catalog/data/api_catalog_repository.dart';
import 'package:reliabilityos_mobile/features/catalog/domain/catalog_models.dart';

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

void main() {
  late AppDatabase database;
  late DocumentCache cache;
  late FakeCatalogClock clock;
  late _RecordingAdapter adapter;
  late ApiCatalogRepository repository;

  void setUpAdapter(ResponseBody Function(RequestOptions options) handler) {
    adapter = _RecordingAdapter(handler);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = adapter;
    final catalogApi = api.CatalogApi(dio, api.standardSerializers);
    final servicesApi = api.ServicesApi(dio, api.standardSerializers);
    repository = ApiCatalogRepository(catalogApi, servicesApi, cache, clock);
  }

  setUp(() {
    database = AppDatabase.memory();
    cache = DocumentCache(database);
    clock = FakeCatalogClock();
    setUpAdapter((_) => _json({'unexpected': true}, status: 500));
  });

  tearDown(() async {
    await database.close();
  });

  test(
    'listServices maps summary, items, filters and org-scoped cache',
    () async {
      setUpAdapter(
        (_) => _json({
          'serverNow': '2027-01-10T10:00:00.000Z',
          'summary': {
            'totalServices': 2,
            'clientCount': 2,
            'noOpenIncident': 1,
            'openBySeverity': {'SEV1': 1, 'SEV2': 0, 'SEV3': 0, 'SEV4': 0},
          },
          'items': [
            {
              'id': 'svc-1',
              'name': 'payments-api',
              'client': {'id': 'client-1', 'name': 'Kiryana Mart'},
              'criticality': 'critical',
              'environment': 'production',
              'openIncident': {
                'id': 'incident-1',
                'number': 214,
                'severity': 'SEV1',
                'status': 'triggered',
              },
            },
          ],
          'nextCursor': null,
          'hasMore': false,
        }),
      );
      const filter = ServiceListFilter(
        query: 'pay',
        clientId: 'client-1',
        openIncident: true,
        critical: true,
        archived: false,
      );
      final fetched = await repository.fetchServiceList(
        orgId: 'org-a',
        filter: filter,
      );
      final result = fetched.value;
      expect(result.summary.totalServices, 2);
      expect(result.summary.clientCount, 2);
      expect(result.summary.noOpenIncident, 1);
      expect(result.summary.openCount(Severity.sev1), 1);
      expect(result.items.single.name, 'payments-api');
      expect(result.items.single.criticality, ServiceCriticality.critical);
      expect(result.items.single.openIncident?.severity, Severity.sev1);
      final request = adapter.requests.single;
      expect(request.path, '/v1/orgs/org-a/services');
      expect(request.queryParameters['q'], 'pay');
      expect(request.queryParameters['clientId'], 'client-1');
      expect(request.queryParameters['openIncident'].toString(), 'true');
      expect(request.queryParameters['critical'].toString(), 'true');
      expect(request.queryParameters['archived'].toString(), 'false');

      final cached = await repository.readServiceList(
        orgId: 'org-a',
        filter: filter,
      );
      expect(cached?.value.items.single.id, 'svc-1');
      expect(cached?.value.summary.openCount(Severity.sev1), 1);
      expect(
        await repository.readServiceList(orgId: 'org-b', filter: filter),
        isNull,
      );
    },
  );

  test(
    'getService maps links, dependencies, open incidents and null policy',
    () async {
      setUpAdapter(
        (_) => _json({
          'serverNow': '2027-01-10T10:00:00.000Z',
          'id': 'svc-1',
          'name': 'payments-api',
          'description': 'Handles payments.',
          'client': {'id': 'client-1', 'name': 'Kiryana Mart'},
          'project': {'id': 'proj-1', 'name': 'Checkout'},
          'ownerTeam': 'Platform team',
          'criticality': 'critical',
          'environment': 'production',
          'links': {
            'repository': 'https://example.test/repo',
            'dashboard': null,
            'runbook': 'https://example.test/runbook',
          },
          'escalationPolicy': null,
          'dependencies': [
            {'id': 'svc-2', 'name': 'postgres-main', 'direction': 'depends_on'},
          ],
          'openIncidents': [
            {
              'id': 'incident-1',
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
            },
          ],
        }),
      );
      final detail = await repository.fetchServiceDetail(
        orgId: 'org-a',
        serviceId: 'svc-1',
      );
      expect(detail.value.name, 'payments-api');
      expect(detail.value.links.runbook, 'https://example.test/runbook');
      expect(detail.value.escalationPolicyName, isNull);
      expect(
        detail.value.dependencies.single.direction,
        DependencyDirection.dependsOn,
      );
      expect(detail.value.openIncidents.single.number, 214);
      expect(adapter.requests.single.path, '/v1/orgs/org-a/services/svc-1');

      final cached = await repository.readServiceDetail(
        orgId: 'org-a',
        serviceId: 'svc-1',
      );
      expect(
        cached?.value.openIncidents.single.title,
        'Checkout payments failing',
      );
    },
  );

  test('getClient maps targets, targetsMet, months and null report', () async {
    setUpAdapter(
      (_) => _json({
        'serverNow': '2027-01-10T10:00:00.000Z',
        'id': 'client-1',
        'name': 'Kiryana Mart',
        'projectCount': 2,
        'serviceCount': 6,
        'targets': [
          {'severity': 'SEV1', 'ackMinutes': 5, 'resolveMinutes': 60},
          {'severity': 'SEV4', 'ackMinutes': 240, 'resolveMinutes': 4320},
        ],
        'targetsMet': {
          'periodStart': '2027-01-01T00:00:00.000Z',
          'periodEnd': '2027-02-01T00:00:00.000Z',
          'met': 9,
          'total': 11,
          'percent': 82,
        },
        'incidentsByMonth': [
          {'month': '2026-12', 'count': 11},
        ],
        'report': null,
      }),
    );
    final detail = await repository.fetchClientDetail(
      orgId: 'org-a',
      clientId: 'client-1',
    );
    expect(detail.value.targets, hasLength(2));
    expect(detail.value.targets.first.severity, Severity.sev1);
    expect(detail.value.targetsMet.percent, 82);
    expect(detail.value.incidentsByMonth.single.month, '2026-12');
    expect(detail.value.reportAvailable, isFalse);
    expect(adapter.requests.single.path, '/v1/orgs/org-a/clients/client-1');
  });

  test('maps forbidden errors', () async {
    setUpAdapter(
      (_) => _json({
        'code': 'forbidden',
        'message': 'Permission denied',
      }, status: 403),
    );
    await expectLater(
      repository.fetchServiceDetail(orgId: 'org-a', serviceId: 'svc-1'),
      throwsA(
        isA<ApiFailure>().having(
          (failure) => failure.isForbidden,
          'forbidden',
          isTrue,
        ),
      ),
    );
  });
}
