import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reliabilityos_mobile/core/domain/severity.dart';
import 'package:reliabilityos_mobile/features/incidents/application/incidents_providers.dart';
import 'package:reliabilityos_mobile/features/incidents/domain/incident_models.dart';
import 'package:reliabilityos_mobile/features/incidents/presentation/alert_detail_screen.dart';
import 'package:reliabilityos_mobile/features/incidents/presentation/declare_incident_screen.dart';
import 'package:reliabilityos_mobile/features/incidents/presentation/incident_detail_screen.dart';
import 'package:reliabilityos_mobile/features/incidents/presentation/incidents_screen.dart';
import 'package:reliabilityos_mobile/l10n/app_localizations.dart';

import 'fakes.dart';

const _responderActor = IncidentActor(
  orgId: incidentOrgId,
  userId: incidentUserId,
  userName: 'Sara Ahmed',
  canRespond: true,
  canDeclare: true,
);

const _observerActor = IncidentActor(
  orgId: incidentOrgId,
  userId: incidentUserId,
  userName: 'Sara Ahmed',
  canRespond: false,
  canDeclare: false,
);

Widget _pump(
  WidgetTester tester,
  Widget child, {
  required FakeIncidentRepository repository,
  FakeIncidentClock? clock,
  FakeIdempotencyKeyGenerator? keys,
}) {
  tester.view.physicalSize = const Size(393, 4000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  return ProviderScope(
    key: UniqueKey(),
    overrides: [
      incidentRepositoryProvider.overrideWithValue(repository),
      incidentClockProvider.overrideWithValue(clock ?? FakeIncidentClock()),
      idempotencyKeyGeneratorProvider.overrideWithValue(
        keys ?? FakeIdempotencyKeyGenerator(),
      ),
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
  testWidgets('incident list shows rows and hides declare for observers', (
    tester,
  ) async {
    final repository = FakeIncidentRepository();
    await tester.pumpWidget(
      _pump(
        tester,
        const IncidentsScreen(actor: _responderActor),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Incidents'), findsOneWidget);
    expect(find.text('Checkout payments failing'), findsOneWidget);
    expect(find.byKey(const ValueKey('declare-incident')), findsOneWidget);
    expect(find.text('Search title, number or service'), findsOneWidget);

    await tester.pumpWidget(
      _pump(
        tester,
        const IncidentsScreen(actor: _observerActor),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('declare-incident')), findsNothing);
    expect(find.text('Checkout payments failing'), findsOneWidget);
  });

  testWidgets('incident list switches to resolved tab and empty state', (
    tester,
  ) async {
    final repository = FakeIncidentRepository()
      ..page = sampleIncidentPage()
      ..cachedResolvedPage = null;
    await tester.pumpWidget(
      _pump(
        tester,
        const IncidentsScreen(actor: _responderActor),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Checkout payments failing'), findsOneWidget);

    repository.page = IncidentPage(
      serverNow: DateTime.utc(2027, 1, 10, 10),
      items: const [],
      hasMore: false,
    );
    await tester.tap(find.text('Resolved'));
    await tester.pumpAndSettle();
    expect(find.text('No resolved incidents'), findsOneWidget);
    expect(repository.lastFilter?.statuses, const [IncidentStatus.resolved]);
  });

  testWidgets(
    'incident detail shows dock for responders and not for observers',
    (tester) async {
      final repository = FakeIncidentRepository();
      await tester.pumpWidget(
        _pump(
          tester,
          const IncidentDetailScreen(
            orgId: incidentOrgId,
            incidentId: incidentId,
            actor: _responderActor,
          ),
          repository: repository,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Checkout payments failing'), findsOneWidget);
      expect(find.text('Acknowledge'), findsOneWidget);
      expect(find.text('Assign'), findsOneWidget);
      expect(find.text('Add note'), findsOneWidget);
      expect(find.text('Incident created'), findsOneWidget);
      expect(find.text('to acknowledge'), findsOneWidget);

      await tester.tap(find.text('Responders'));
      await tester.pumpAndSettle();
      expect(find.text('Sara Ahmed'), findsOneWidget);
      expect(find.text('Add responder or change role'), findsOneWidget);

      await tester.tap(find.text('Alerts'));
      await tester.pumpAndSettle();
      expect(find.text('HTTP 502 from payment gateway'), findsOneWidget);
      expect(find.text('Occurrences across 1 alerts'), findsOneWidget);

      await tester.pumpWidget(
        _pump(
          tester,
          const IncidentDetailScreen(
            orgId: incidentOrgId,
            incidentId: incidentId,
            actor: _observerActor,
          ),
          repository: repository,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Acknowledge'), findsNothing);
      expect(find.text('Assign'), findsNothing);
      expect(
        find.text(
          'You have view-only access. Operational actions are not available.',
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'acknowledgement shows confirming and only confirms after server',
    (tester) async {
      final repository = FakeIncidentRepository();
      await tester.pumpWidget(
        _pump(
          tester,
          const IncidentDetailScreen(
            orgId: incidentOrgId,
            incidentId: incidentId,
            actor: _responderActor,
          ),
          repository: repository,
        ),
      );
      await tester.pumpAndSettle();

      final completer = Completer<IncidentActionState>();
      repository.onAcknowledge = () => completer.future;
      await tester.tap(find.text('Acknowledge'));
      await tester.pump();

      expect(find.text('Confirming...'), findsOneWidget);
      expect(
        find.text('Waiting for the server. Not acknowledged yet.'),
        findsOneWidget,
      );
      expect(find.text('to acknowledge'), findsNothing);

      completer.complete(acknowledgedState());
      await tester.pumpAndSettle();

      expect(find.text('Confirming...'), findsNothing);
      expect(find.text('Acknowledge'), findsNothing);
      expect(find.text('to resolve'), findsOneWidget);
      expect(repository.ackCalls, 1);
    },
  );

  testWidgets('offline acknowledgement queues and retries with same key', (
    tester,
  ) async {
    final repository = FakeIncidentRepository()..ackError = offlineFailure();
    await tester.pumpWidget(
      _pump(
        tester,
        const IncidentDetailScreen(
          orgId: incidentOrgId,
          incidentId: incidentId,
          actor: _responderActor,
        ),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Acknowledge'));
    await tester.pumpAndSettle();

    expect(find.text('Acknowledgement queued offline'), findsOneWidget);
    expect(find.text('Retry acknowledgement'), findsWidgets);
    expect(repository.pending, hasLength(1));
    expect(repository.pending.single.idempotencyKey, 'key-1');

    repository.ackError = null;
    await tester.tap(find.text('Retry acknowledgement').last);
    await tester.pumpAndSettle();

    expect(find.text('Acknowledgement queued offline'), findsNothing);
    expect(repository.pending, isEmpty);
    expect(repository.acknowledgedKeys, ['key-1', 'key-1']);
  });

  testWidgets('declare screen validates, shows no paging toggle and submits', (
    tester,
  ) async {
    final repository = FakeIncidentRepository()
      ..declareError = offlineFailure();
    final keys = FakeIdempotencyKeyGenerator();
    await tester.pumpWidget(
      _pump(
        tester,
        const DeclareIncidentScreen(actor: _responderActor),
        repository: repository,
        keys: keys,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Declare incident'), findsOneWidget);
    expect(find.text('Page the on-call engineer'), findsNothing);
    expect(
      find.text(
        'Paging is not available yet. This incident is created without paging anyone.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(FilledButton, 'Create incident'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a title.'), findsOneWidget);
    expect(find.text('Choose a service.'), findsOneWidget);
    expect(find.text('Describe what is happening.'), findsOneWidget);

    await tester.enterText(
      find.byType(TextField).first,
      'Login emails failing',
    );
    await tester.tap(find.text('Choose a service'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('payments-api'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField).last,
      'No sign-in emails since 01:40.',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Create incident'));
    await tester.pumpAndSettle();

    expect(repository.declareCalls, 1);
    expect(repository.lastDeclareSeverity, 'SEV2');
    expect(repository.lastDeclareIdempotencyKey, 'key-1');
    expect(keys.generated, ['key-1']);
    expect(find.text('Check your connection and try again.'), findsOneWidget);
  });

  testWidgets('alert detail renders fields, chart and source link', (
    tester,
  ) async {
    final repository = FakeIncidentRepository();
    await tester.pumpWidget(
      _pump(
        tester,
        const AlertDetailScreen(
          orgId: incidentOrgId,
          incidentId: incidentId,
          alertId: alertId,
        ),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('HTTP 502 from payment gateway'), findsOneWidget);
    expect(find.text('Alertmanager, ×37'), findsOneWidget);
    expect(find.text('route=/checkout, code=502'), findsOneWidget);
    expect(find.text('Open source in Alertmanager'), findsOneWidget);
    expect(find.text('Occurrences'), findsOneWidget);
  });

  testWidgets('version conflict shows a reconciliation banner', (tester) async {
    final repository = FakeIncidentRepository();
    await tester.pumpWidget(
      _pump(
        tester,
        const IncidentDetailScreen(
          orgId: incidentOrgId,
          incidentId: incidentId,
          actor: _responderActor,
        ),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();

    final conflictState = IncidentActionState(
      id: incidentId,
      number: 214,
      title: 'Checkout payments failing',
      status: IncidentStatus.investigating,
      severity: Severity.sev2,
      version: 5,
      updatedAt: DateTime.utc(2027, 1, 10, 10, 2),
      serverNow: DateTime.utc(2027, 1, 10, 10, 2),
    );
    repository.detail = sampleIncidentDetail(
      version: 5,
      severity: Severity.sev2,
    );
    repository.onAddNote = () async {
      throw IncidentVersionConflict(current: conflictState);
    };

    await tester.tap(find.text('Add note'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Checking release 4.12.');
    await tester.tap(find.widgetWithText(FilledButton, 'Add to timeline'));
    await tester.pumpAndSettle();

    expect(find.text('Incident changed'), findsOneWidget);
    expect(
      find.text(
        'Someone else updated this incident. The latest version is shown.',
      ),
      findsWidgets,
    );
  });
}
