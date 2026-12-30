@Tags(['golden'])
library;

import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reliabilityos_mobile/features/catalog/application/catalog_providers.dart';
import 'package:reliabilityos_mobile/features/catalog/presentation/services_screen.dart';
import 'package:reliabilityos_mobile/features/incidents/application/incidents_providers.dart';
import 'package:reliabilityos_mobile/features/incidents/presentation/incident_detail_screen.dart';
import 'package:reliabilityos_mobile/l10n/app_localizations.dart';

import '../features/catalog/fakes.dart';
import '../features/incidents/fakes.dart';

final _servicesKey = GlobalKey();
final _incidentKey = GlobalKey();

Widget _frame({required GlobalKey key, required Widget child}) {
  return RepaintBoundary(
    key: key,
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      themeMode: ThemeMode.dark,
      theme: ReliabilityTheme.dark(),
      darkTheme: ReliabilityTheme.dark(),
      debugShowCheckedModeBanner: false,
      home: child,
    ),
  );
}

void main() {
  testWidgets('Stage C services list matches the approved baseline', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          catalogClockProvider.overrideWithValue(FakeCatalogClock()),
          catalogRepositoryProvider.overrideWithValue(FakeCatalogRepository()),
        ],
        child: _frame(
          key: _servicesKey,
          child: const ServicesScreen(orgId: 'org-a'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byKey(_servicesKey),
      matchesGoldenFile('goldens/stage_c_services.png'),
    );
  });

  testWidgets('Stage C incident detail matches the approved baseline', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          incidentClockProvider.overrideWithValue(FakeIncidentClock()),
          incidentRepositoryProvider.overrideWithValue(
            FakeIncidentRepository(),
          ),
          idempotencyKeyGeneratorProvider.overrideWithValue(
            FakeIdempotencyKeyGenerator(),
          ),
        ],
        child: _frame(
          key: _incidentKey,
          child: const IncidentDetailScreen(
            orgId: incidentOrgId,
            incidentId: incidentId,
            actor: IncidentActor(
              orgId: incidentOrgId,
              userId: incidentUserId,
              userName: 'Sara Ahmed',
              canRespond: true,
              canDeclare: true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byKey(_incidentKey),
      matchesGoldenFile('goldens/stage_c_incident_detail.png'),
    );
  });
}
