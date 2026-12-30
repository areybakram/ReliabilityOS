import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reliabilityos_mobile/app/app.dart';
import 'package:reliabilityos_mobile/features/auth/application/auth_controller.dart';
import 'package:reliabilityos_mobile/features/auth/application/auth_event_sink.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_models.dart';
import 'package:reliabilityos_mobile/features/system/application/version_gate_controller.dart';
import 'package:reliabilityos_mobile/features/system/domain/app_build_info.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_number.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_policy.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_policy_repository.dart';

import 'package:reliabilityos_mobile/features/catalog/application/catalog_providers.dart';
import 'package:reliabilityos_mobile/features/incidents/application/incidents_providers.dart';

import '../features/auth/fakes.dart';
import '../features/catalog/fakes.dart';
import '../features/incidents/fakes.dart';

const _currentBuild = AppBuildInfo(
  versionLabel: '0.1.0',
  version: VersionNumber(major: 0, minor: 1, patch: 0),
  buildNumber: 1,
  platform: AppPlatform.android,
);

VersionPolicy _policy({
  String minimumVersion = '0.1.0',
  int minimumBuild = 1,
  String? webConsoleUrl = 'https://app.example.test',
}) {
  return VersionPolicy(
    minimumVersion: VersionNumber.parse(minimumVersion),
    minimumBuild: minimumBuild,
    updateUrl: Uri.parse('https://updates.example.test/android'),
    webConsoleUrl: webConsoleUrl == null ? null : Uri.parse(webConsoleUrl),
  );
}

Widget _app({
  required Future<VersionPolicy> Function(AppBuildInfo) fetchPolicy,
  AppBuildInfo buildInfo = _currentBuild,
  FakeAuthRepository? repository,
  FakeAuthTokenStore? store,
}) {
  return ProviderScope(
    overrides: [
      appBuildInfoProvider.overrideWith((ref) async => buildInfo),
      versionPolicyRepositoryProvider.overrideWithValue(
        _FakeRepository(fetchPolicy),
      ),
      authRepositoryProvider.overrideWithValue(
        repository ?? FakeAuthRepository(),
      ),
      authTokenStoreProvider.overrideWithValue(store ?? FakeAuthTokenStore()),
      deviceInfoProvider.overrideWithValue(FakeDeviceInfoProvider()),
      orgDataCleanerProvider.overrideWithValue(FakeOrgScopedDataCleaner()),
      authClockProvider.overrideWithValue(FakeAuthClock()),
      authEventSinkProvider.overrideWithValue(AuthEventSink()),
      catalogClockProvider.overrideWithValue(FakeCatalogClock()),
      catalogRepositoryProvider.overrideWithValue(FakeCatalogRepository()),
      incidentClockProvider.overrideWithValue(FakeIncidentClock()),
      incidentRepositoryProvider.overrideWithValue(FakeIncidentRepository()),
    ],
    child: const ReliabilityOsApp(),
  );
}

class _FakeRepository implements VersionPolicyRepository {
  _FakeRepository(this._fetch);

  final Future<VersionPolicy> Function(AppBuildInfo) _fetch;

  @override
  Future<VersionPolicy> fetchPolicy(AppBuildInfo buildInfo) =>
      _fetch(buildInfo);
}

void main() {
  testWidgets(
    'shows sign-in after a successful version check and opens the shell',
    (tester) async {
      final repository = FakeAuthRepository()
        ..loginHandler = (_, _, _) async => LoginAuthenticated(testSession());
      await tester.pumpWidget(
        _app(fetchPolicy: (_) async => _policy(), repository: repository),
      );
      await tester.pumpAndSettle();

      expect(find.text('Sign in to receive your pages.'), findsOneWidget);

      await tester.enterText(
        find.byType(TextField).at(0),
        'sara@northpeak.dev',
      );
      await tester.enterText(
        find.byType(TextField).at(1),
        'Correct-Horse-Battery-9',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
      await tester.pumpAndSettle();

      expect(
        find.text('The Overview screen will be connected in later slices.'),
        findsOneWidget,
      );

      await tester.tap(find.text('Incidents'));
      await tester.pumpAndSettle();
      expect(find.text('Checkout payments failing'), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      expect(
        find.text('The Profile screen will be connected in later slices.'),
        findsOneWidget,
      );
      expect(find.text('Sign out'), findsOneWidget);
    },
  );

  testWidgets(
    'sign-in screen meets basic Android tap target and label guidelines',
    (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(_app(fetchPolicy: (_) async => _policy()));
      await tester.pumpAndSettle();

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    },
  );

  testWidgets('shows loading while the version check is in flight', (
    tester,
  ) async {
    final completer = Completer<VersionPolicy>();
    await tester.pumpWidget(_app(fetchPolicy: (_) => completer.future));
    await tester.pump();

    expect(find.text('Checking for updates'), findsOneWidget);

    completer.complete(_policy());
    await tester.pumpAndSettle();
    expect(find.text('Sign in to receive your pages.'), findsOneWidget);
  });

  testWidgets('shows the update-required screen when below minimum version', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(fetchPolicy: (_) async => _policy(minimumVersion: '2.0.0')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Update the app'), findsOneWidget);
    expect(find.text('Update now'), findsOneWidget);
    expect(find.text('Open the web console'), findsOneWidget);
    expect(find.text('Not built yet'), findsNothing);
  });

  testWidgets('shows an error and retry when the version check fails', (
    tester,
  ) async {
    var attempts = 0;
    await tester.pumpWidget(
      _app(
        fetchPolicy: (_) async {
          attempts++;
          throw Exception('network unavailable');
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Could not check for updates'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(attempts, 2);
    expect(find.text('Could not check for updates'), findsOneWidget);
  });
}
