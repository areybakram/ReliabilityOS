import 'package:reliabilityos_mobile/core/clock/app_clock.dart';
import 'package:reliabilityos_mobile/core/domain/severity.dart';
import 'package:reliabilityos_mobile/features/catalog/domain/catalog_models.dart';
import 'package:reliabilityos_mobile/features/catalog/domain/catalog_repository.dart';

final class FakeCatalogClock implements AppClock {
  FakeCatalogClock([DateTime? current])
    : current = current ?? DateTime.utc(2027, 1, 10, 10);

  DateTime current;

  @override
  DateTime now() => current;
}

final class FakeCatalogRepository implements CatalogRepository {
  CachedValue<ServiceListResult>? cachedServiceList;
  CachedValue<ServiceListResult> serviceListResult = CachedValue(
    value: sampleServiceList(),
    fetchedAt: DateTime.utc(2027, 1, 10, 10),
  );
  CachedValue<ServiceDetail>? cachedServiceDetail;
  CachedValue<ServiceDetail> serviceDetail = CachedValue(
    value: sampleServiceDetail(),
    fetchedAt: DateTime.utc(2027, 1, 10, 10),
  );
  CachedValue<ClientDetail>? cachedClientDetail;
  CachedValue<ClientDetail> clientDetail = CachedValue(
    value: sampleClientDetail(),
    fetchedAt: DateTime.utc(2027, 1, 10, 10),
  );

  Object? listError;
  Object? serviceDetailError;
  Object? clientDetailError;

  int fetchListCalls = 0;
  int fetchServiceDetailCalls = 0;
  int fetchClientDetailCalls = 0;
  String? lastQuery;
  String? lastClientId;
  bool? lastOpenIncident;
  bool? lastCritical;
  bool? lastArchived;
  String? lastCursor;

  List<CatalogClient> clients = const [
    CatalogClient(
      id: '0198f2b0-0000-7000-8000-000000000301',
      name: 'Kiryana Mart',
    ),
    CatalogClient(
      id: '0198f2b0-0000-7000-8000-000000000302',
      name: 'Lumen Clinic',
    ),
  ];

  @override
  Future<List<CatalogClient>> fetchClients(String orgId) async => clients;

  @override
  Future<CachedValue<ServiceListResult>?> readServiceList({
    required String orgId,
    required ServiceListFilter filter,
    String? cursor,
  }) async {
    return cachedServiceList;
  }

  @override
  Future<CachedValue<ServiceListResult>> fetchServiceList({
    required String orgId,
    required ServiceListFilter filter,
    String? cursor,
  }) async {
    fetchListCalls++;
    lastQuery = filter.query;
    lastClientId = filter.clientId;
    lastOpenIncident = filter.openIncident;
    lastCritical = filter.critical;
    lastArchived = filter.archived;
    lastCursor = cursor;
    final error = listError;
    if (error != null) {
      throw error;
    }
    return serviceListResult;
  }

  @override
  Future<CachedValue<ServiceDetail>?> readServiceDetail({
    required String orgId,
    required String serviceId,
  }) async {
    return cachedServiceDetail;
  }

  @override
  Future<CachedValue<ServiceDetail>> fetchServiceDetail({
    required String orgId,
    required String serviceId,
  }) async {
    fetchServiceDetailCalls++;
    final error = serviceDetailError;
    if (error != null) {
      throw error;
    }
    return serviceDetail;
  }

  @override
  Future<CachedValue<ClientDetail>?> readClientDetail({
    required String orgId,
    required String clientId,
  }) async {
    return cachedClientDetail;
  }

  @override
  Future<CachedValue<ClientDetail>> fetchClientDetail({
    required String orgId,
    required String clientId,
  }) async {
    fetchClientDetailCalls++;
    final error = clientDetailError;
    if (error != null) {
      throw error;
    }
    return clientDetail;
  }
}

ServiceListResult sampleServiceList({List<ServiceSummary>? items}) {
  final services =
      items ??
      const [
        ServiceSummary(
          id: '0198f2b0-0000-7000-8000-000000000201',
          name: 'payments-api',
          clientId: '0198f2b0-0000-7000-8000-000000000301',
          clientName: 'Kiryana Mart',
          criticality: ServiceCriticality.critical,
          environment: 'production',
          openIncident: OpenIncidentRef(
            id: '0198f2b0-0000-7000-8000-000000000501',
            number: 214,
            severity: Severity.sev1,
            status: IncidentStatus.triggered,
          ),
        ),
        ServiceSummary(
          id: '0198f2b0-0000-7000-8000-000000000202',
          name: 'media-worker',
          clientId: '0198f2b0-0000-7000-8000-000000000302',
          clientName: 'Lumen Clinic',
          criticality: ServiceCriticality.high,
          environment: 'production',
        ),
      ];
  return ServiceListResult(
    serverNow: DateTime.utc(2027, 1, 10, 10),
    summary: ServiceListSummary(
      totalServices: services.length,
      clientCount: services.map((service) => service.clientId).toSet().length,
      noOpenIncident: services
          .where((service) => service.openIncident == null)
          .length,
      openBySeverity: const {
        Severity.sev1: 1,
        Severity.sev2: 0,
        Severity.sev3: 0,
        Severity.sev4: 0,
      },
    ),
    items: services,
    hasMore: false,
  );
}

ServiceDetail sampleServiceDetail() {
  return ServiceDetail(
    serverNow: DateTime.utc(2027, 1, 10, 10),
    id: '0198f2b0-0000-7000-8000-000000000201',
    name: 'payments-api',
    description: 'Handles payments for checkout.',
    clientId: '0198f2b0-0000-7000-8000-000000000301',
    clientName: 'Kiryana Mart',
    projectId: '0198f2b0-0000-7000-8000-000000000401',
    projectName: 'Checkout',
    ownerTeam: 'Platform team',
    criticality: ServiceCriticality.critical,
    environment: 'production',
    links: const ServiceLinks(
      repository: 'https://example.test/repo',
      dashboard: 'https://example.test/dashboard',
      runbook: 'https://example.test/runbook',
    ),
    escalationPolicyName: null,
    dependencies: const [
      ServiceDependency(
        id: '0198f2b0-0000-7000-8000-000000000203',
        name: 'postgres-main',
        direction: DependencyDirection.dependsOn,
      ),
      ServiceDependency(
        id: '0198f2b0-0000-7000-8000-000000000204',
        name: 'web-checkout',
        direction: DependencyDirection.dependedBy,
      ),
    ],
    openIncidents: [
      CatalogIncidentSummary(
        id: '0198f2b0-0000-7000-8000-000000000501',
        number: 214,
        title: 'Checkout payments failing',
        status: IncidentStatus.triggered,
        severity: Severity.sev1,
        createdAt: DateTime.utc(2027, 1, 10, 9, 50),
      ),
    ],
  );
}

ClientDetail sampleClientDetail() {
  return ClientDetail(
    serverNow: DateTime.utc(2027, 1, 10, 10),
    id: '0198f2b0-0000-7000-8000-000000000301',
    name: 'Kiryana Mart',
    projectCount: 2,
    serviceCount: 6,
    targets: const [
      ClientTarget(severity: Severity.sev1, ackMinutes: 5, resolveMinutes: 60),
      ClientTarget(
        severity: Severity.sev2,
        ackMinutes: 15,
        resolveMinutes: 240,
      ),
      ClientTarget(
        severity: Severity.sev3,
        ackMinutes: 60,
        resolveMinutes: 1440,
      ),
      ClientTarget(
        severity: Severity.sev4,
        ackMinutes: 240,
        resolveMinutes: 4320,
      ),
    ],
    targetsMet: ClientTargetsMet(
      periodStart: DateTime.utc(2027, 1, 1),
      periodEnd: DateTime.utc(2027, 2, 1),
      met: 9,
      total: 11,
      percent: 82,
    ),
    incidentsByMonth: const [
      ClientMonthCount(month: '2026-08', count: 9),
      ClientMonthCount(month: '2026-09', count: 6),
      ClientMonthCount(month: '2026-10', count: 12),
    ],
    reportAvailable: false,
  );
}
