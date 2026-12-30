import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/core/domain/severity.dart';
import 'package:reliabilityos_mobile/core/errors/api_failure.dart';
import 'package:reliabilityos_mobile/features/catalog/application/catalog_list_controller.dart';
import 'package:reliabilityos_mobile/features/catalog/application/catalog_providers.dart';
import 'package:reliabilityos_mobile/features/catalog/application/client_detail_controller.dart';
import 'package:reliabilityos_mobile/features/catalog/application/service_detail_controller.dart';
import 'package:reliabilityos_mobile/features/catalog/domain/catalog_models.dart';

import 'fakes.dart';

void main() {
  late FakeCatalogRepository repository;
  late FakeCatalogClock clock;
  late ProviderContainer container;

  setUp(() {
    repository = FakeCatalogRepository();
    clock = FakeCatalogClock();
    container = ProviderContainer(
      overrides: [
        catalogRepositoryProvider.overrideWithValue(repository),
        catalogClockProvider.overrideWithValue(clock),
      ],
    );
    addTearDown(container.dispose);
  });

  const args = CatalogListArgs(orgId: 'org-a', filter: ServiceListFilter());

  test('shows cached services first and refreshes from the server', () async {
    repository.cachedServiceList = CachedValue(
      value: sampleServiceList(),
      fetchedAt: DateTime.utc(2027, 1, 10, 9, 55),
    );

    final initial = await container.read(catalogListProvider(args).future);
    expect(initial.fromCache, isTrue);
    expect(initial.refreshing, isTrue);
    expect(initial.result?.items.first.name, 'payments-api');
    expect(initial.fetchedAt, DateTime.utc(2027, 1, 10, 9, 55));
    expect(repository.fetchListCalls, 0);

    await container.read(catalogListProvider(args).notifier).refresh();
    final refreshed = container.read(catalogListProvider(args)).value!;
    expect(repository.fetchListCalls, 1);
    expect(refreshed.fromCache, isFalse);
    expect(refreshed.refreshing, isFalse);
    expect(refreshed.failure, isNull);
  });

  test('loads from the network when no cache exists', () async {
    final initial = await container.read(catalogListProvider(args).future);
    expect(initial.result, isNull);
    expect(initial.loading, isTrue);

    await container.read(catalogListProvider(args).notifier).refresh();
    final state = container.read(catalogListProvider(args)).value!;
    expect(state.loading, isFalse);
    expect(state.result, isNotNull);
  });

  test(
    'keeps cached data with an offline failure when refresh fails',
    () async {
      repository.cachedServiceList = CachedValue(
        value: sampleServiceList(),
        fetchedAt: DateTime.utc(2027, 1, 10, 9, 55),
      );
      repository.listError = const ApiFailure(code: 'network_error');

      await container.read(catalogListProvider(args).future);
      await container.read(catalogListProvider(args).notifier).refresh();

      final state = container.read(catalogListProvider(args)).value!;
      expect(state.failure, CatalogFailureKind.offline);
      expect(state.result, isNotNull);
      expect(state.fromCache, isTrue);
    },
  );

  test('passes filters and paginates services', () async {
    repository.serviceListResult = CachedValue(
      value: ServiceListResult(
        serverNow: DateTime.utc(2027, 1, 10, 10),
        summary: sampleServiceList().summary,
        items: [sampleServiceList().items.first],
        hasMore: true,
        nextCursor: 'cursor-1',
      ),
      fetchedAt: DateTime.utc(2027, 1, 10, 10),
    );
    const filtered = CatalogListArgs(
      orgId: 'org-a',
      filter: ServiceListFilter(
        query: 'pay',
        clientId: 'client-1',
        openIncident: true,
        critical: true,
        archived: false,
      ),
    );
    await container.read(catalogListProvider(filtered).future);
    await container.read(catalogListProvider(filtered).notifier).refresh();
    expect(repository.lastQuery, 'pay');
    expect(repository.lastClientId, 'client-1');
    expect(repository.lastOpenIncident, isTrue);
    expect(repository.lastCritical, isTrue);
    expect(repository.lastArchived, isFalse);

    repository.serviceListResult = CachedValue(
      value: ServiceListResult(
        serverNow: DateTime.utc(2027, 1, 10, 10, 1),
        summary: sampleServiceList().summary,
        items: [sampleServiceList().items.last],
        hasMore: false,
      ),
      fetchedAt: DateTime.utc(2027, 1, 10, 10, 1),
    );
    await container.read(catalogListProvider(filtered).notifier).loadMore();
    final state = container.read(catalogListProvider(filtered)).value!;
    expect(repository.lastCursor, 'cursor-1');
    expect(state.result?.items, hasLength(2));
    expect(state.result?.hasMore, isFalse);
  });

  test('service detail and client detail use cache and refresh', () async {
    repository.cachedServiceDetail = CachedValue(
      value: sampleServiceDetail(),
      fetchedAt: DateTime.utc(2027, 1, 10, 9, 55),
    );
    const serviceArgs = ServiceDetailArgs(orgId: 'org-a', serviceId: 'svc-1');
    final cached = await container.read(
      serviceDetailProvider(serviceArgs).future,
    );
    expect(cached.fromCache, isTrue);
    await container.read(serviceDetailProvider(serviceArgs).notifier).refresh();
    final detail = container.read(serviceDetailProvider(serviceArgs)).value!;
    expect(detail.fromCache, isFalse);
    expect(detail.detail?.escalationPolicyName, isNull);
    expect(repository.fetchServiceDetailCalls, 1);

    repository.cachedClientDetail = CachedValue(
      value: sampleClientDetail(),
      fetchedAt: DateTime.utc(2027, 1, 10, 9, 55),
    );
    const clientArgs = ClientDetailArgs(orgId: 'org-a', clientId: 'client-1');
    await container.read(clientDetailProvider(clientArgs).future);
    await container.read(clientDetailProvider(clientArgs).notifier).refresh();
    final client = container.read(clientDetailProvider(clientArgs)).value!;
    expect(client.detail?.reportAvailable, isFalse);
    expect(client.detail?.targetsMet.percent, 82);
    expect(repository.fetchClientDetailCalls, 1);
    expect(clock.now(), DateTime.utc(2027, 1, 10, 10));
  });

  test('maps forbidden service detail failures', () async {
    repository.serviceDetailError = const ApiFailure(code: 'forbidden');
    const serviceArgs = ServiceDetailArgs(orgId: 'org-a', serviceId: 'svc-1');
    await container.read(serviceDetailProvider(serviceArgs).future);
    await container.read(serviceDetailProvider(serviceArgs).notifier).refresh();
    final state = container.read(serviceDetailProvider(serviceArgs)).value!;
    expect(state.failure, CatalogFailureKind.forbidden);
    expect(state.detail, isNull);
  });

  test('severity parsing reports unknown values as SEV4', () {
    expect(Severity.tryParse('SEV1'), Severity.sev1);
    expect(Severity.tryParse('nope'), isNull);
  });
}
