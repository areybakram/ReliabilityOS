import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reliabilityos_mobile/core/errors/api_failure.dart';
import 'package:reliabilityos_mobile/features/catalog/application/catalog_providers.dart';
import 'package:reliabilityos_mobile/features/catalog/domain/catalog_models.dart';
import 'package:reliabilityos_mobile/features/catalog/presentation/client_detail_screen.dart';
import 'package:reliabilityos_mobile/features/catalog/presentation/service_detail_screen.dart';
import 'package:reliabilityos_mobile/features/catalog/presentation/services_screen.dart';
import 'package:reliabilityos_mobile/l10n/app_localizations.dart';

import 'fakes.dart';

Widget _pump(
  WidgetTester tester,
  Widget child, {
  required FakeCatalogRepository repository,
  FakeCatalogClock? clock,
}) {
  tester.view.physicalSize = const Size(393, 4000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  return ProviderScope(
    key: UniqueKey(),
    overrides: [
      catalogRepositoryProvider.overrideWithValue(repository),
      catalogClockProvider.overrideWithValue(clock ?? FakeCatalogClock()),
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ReliabilityTheme.dark(),
      home: child,
    ),
  );
}

void main() {
  testWidgets('services list shows summary, rows and filters queries', (
    tester,
  ) async {
    final repository = FakeCatalogRepository();
    await tester.pumpWidget(
      _pump(
        tester,
        const ServicesScreen(orgId: 'org-a'),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Services'), findsWidgets);
    expect(find.text('2 services, 2 clients'), findsOneWidget);
    expect(find.text('payments-api'), findsOneWidget);
    expect(find.text('media-worker'), findsOneWidget);
    expect(find.text('Kiryana Mart'), findsOneWidget);
    expect(find.text('No open incident'), findsWidgets);
    expect(find.text('Search services'), findsOneWidget);

    await tester.tap(find.text('Critical').first);
    await tester.pumpAndSettle();
    expect(repository.lastCritical, isTrue);
  });

  testWidgets('services list shows cached data with offline banner', (
    tester,
  ) async {
    final repository = FakeCatalogRepository()
      ..cachedServiceList = CachedValue(
        value: sampleServiceList(),
        fetchedAt: DateTime.utc(2027, 1, 10, 9, 55),
      )
      ..listError = const ApiFailure(code: 'network_error');
    await tester.pumpWidget(
      _pump(
        tester,
        const ServicesScreen(orgId: 'org-a'),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('payments-api'), findsOneWidget);
    expect(find.textContaining('Saved'), findsOneWidget);
    expect(
      find.text(
        'Showing saved data if available. Check your connection and try again.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('services list shows empty and forbidden states', (tester) async {
    final emptyRepository = FakeCatalogRepository()
      ..serviceListResult = CachedValue(
        value: ServiceListResult(
          serverNow: DateTime.utc(2027, 1, 10, 10),
          summary: const ServiceListSummary(
            totalServices: 0,
            clientCount: 0,
            noOpenIncident: 0,
            openBySeverity: {},
          ),
          items: const [],
          hasMore: false,
        ),
        fetchedAt: DateTime.utc(2027, 1, 10, 10),
      );
    await tester.pumpWidget(
      _pump(
        tester,
        const ServicesScreen(orgId: 'org-a'),
        repository: emptyRepository,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('No services yet'), findsOneWidget);

    final forbiddenRepository = FakeCatalogRepository()
      ..listError = const ApiFailure(code: 'forbidden');
    await tester.pumpWidget(
      _pump(
        tester,
        const ServicesScreen(orgId: 'org-a'),
        repository: forbiddenRepository,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('You do not have permission'), findsOneWidget);
  });

  testWidgets('service detail renders dependencies and honest missing policy', (
    tester,
  ) async {
    final repository = FakeCatalogRepository();
    await tester.pumpWidget(
      _pump(
        tester,
        const ServiceDetailScreen(orgId: 'org-a', serviceId: 'svc-1'),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('payments-api'), findsOneWidget);
    expect(find.text('Dependencies'), findsOneWidget);
    expect(find.text('postgres-main'), findsOneWidget);
    expect(find.text('web-checkout'), findsOneWidget);
    expect(
      find.text(
        'No escalation policy is available yet. Escalation policies arrive in a later stage.',
      ),
      findsOneWidget,
    );
    expect(find.text('Owner'), findsOneWidget);
    expect(find.text('Platform team'), findsOneWidget);
    expect(find.text('Open incidents'), findsOneWidget);
    expect(find.text('Checkout payments failing'), findsOneWidget);
    expect(find.text('Incidents per week'), findsNothing);
  });

  testWidgets('client detail renders targets and honest report notice', (
    tester,
  ) async {
    final repository = FakeCatalogRepository();
    await tester.pumpWidget(
      _pump(
        tester,
        const ClientDetailScreen(orgId: 'org-a', clientId: 'client-1'),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Kiryana Mart'), findsOneWidget);
    expect(find.text('2 projects, 6 services'), findsOneWidget);
    expect(find.text('Targets met'), findsOneWidget);
    expect(find.text('82%'), findsOneWidget);
    expect(
      find.text('9 of 11 incidents met targets this month'),
      findsOneWidget,
    );
    expect(find.text('Client reports'), findsOneWidget);
    expect(
      find.text('Reports are not available yet. They arrive in a later stage.'),
      findsOneWidget,
    );
    expect(find.text('Preview'), findsNothing);
  });

  testWidgets('catalog screens expose semantics labels for key actions', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    final repository = FakeCatalogRepository();
    await tester.pumpWidget(
      _pump(
        tester,
        const ServicesScreen(orgId: 'org-a'),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byTooltip('Refresh'), findsOneWidget);
    expect(find.bySemanticsLabel('payments-api, Kiryana Mart'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('payments-api')), findsOneWidget);
    handle.dispose();
  });
}
