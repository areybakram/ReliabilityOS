import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reliabilityos_mobile/app/app.dart';
import 'package:reliabilityos_mobile/features/auth/application/auth_controller.dart';
import 'package:reliabilityos_mobile/features/auth/application/auth_event_sink.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_failure.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_models.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_state.dart';
import 'package:reliabilityos_mobile/features/auth/domain/organisation_membership.dart';
import 'package:reliabilityos_mobile/features/auth/presentation/accept_invitation_screen.dart';
import 'package:reliabilityos_mobile/features/auth/presentation/reset_password_screen.dart';
import 'package:reliabilityos_mobile/features/system/application/version_gate_controller.dart';
import 'package:reliabilityos_mobile/features/system/domain/app_build_info.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_number.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_policy.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_policy_repository.dart';
import 'package:reliabilityos_mobile/l10n/app_localizations.dart';

import 'fakes.dart';

class _AllowedVersionRepository implements VersionPolicyRepository {
  @override
  Future<VersionPolicy> fetchPolicy(AppBuildInfo buildInfo) async {
    return VersionPolicy(
      minimumVersion: VersionNumber.parse('0.1.0'),
      minimumBuild: 1,
      updateUrl: Uri.parse('https://updates.example.test/android'),
    );
  }
}

const _orgA = OrganisationMembership(
  organizationId: '0198f2b0-0000-7000-8000-000000000101',
  name: 'Northpeak Studio',
  role: OrgRole.responder,
  status: OrgStatus.active,
  permissions: {'incident.view'},
);

const _orgB = OrganisationMembership(
  organizationId: '0198f2b0-0000-7000-8000-000000000102',
  name: 'Orbit Labs',
  role: OrgRole.observer,
  status: OrgStatus.active,
  permissions: {'incident.view'},
);

class _WidgetHarness {
  _WidgetHarness({FakeAuthRepository? repository, FakeAuthTokenStore? store})
    : repository = repository ?? FakeAuthRepository(),
      store = store ?? FakeAuthTokenStore();

  final FakeAuthRepository repository;
  final FakeAuthTokenStore store;
  final cleaner = FakeOrgScopedDataCleaner();
  final device = FakeDeviceInfoProvider();
  final clock = FakeAuthClock();
  final events = AuthEventSink();

  ProviderScope scope({required Widget child}) {
    return ProviderScope(
      overrides: [
        appBuildInfoProvider.overrideWith(
          (ref) async => const AppBuildInfo(
            versionLabel: '0.1.0',
            version: VersionNumber(major: 0, minor: 1, patch: 0),
            buildNumber: 1,
            platform: AppPlatform.android,
          ),
        ),
        versionPolicyRepositoryProvider.overrideWithValue(
          _AllowedVersionRepository(),
        ),
        authRepositoryProvider.overrideWithValue(repository),
        authTokenStoreProvider.overrideWithValue(store),
        deviceInfoProvider.overrideWithValue(device),
        orgDataCleanerProvider.overrideWithValue(cleaner),
        authClockProvider.overrideWithValue(clock),
        authEventSinkProvider.overrideWithValue(events),
      ],
      child: child,
    );
  }

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(scope(child: const ReliabilityOsApp()));
    await tester.pumpAndSettle();
  }

  Future<void> pumpScreen(WidgetTester tester, Widget child) async {
    await tester.pumpWidget(
      scope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ReliabilityTheme.dark(),
          home: child,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }
}

void main() {
  testWidgets('shows sign-in, validates input and signs in to the shell', (
    tester,
  ) async {
    final harness = _WidgetHarness();
    await harness.pumpApp(tester);

    expect(find.text('Sign in to receive your pages.'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();
    expect(find.text('This field is required.'), findsNWidgets(2));

    harness.repository.loginHandler = (email, password, device) async {
      throw const AuthFailure(code: 'invalid_credentials');
    };
    await tester.enterText(find.byType(TextField).at(0), 'sara@northpeak.dev');
    await tester.enterText(find.byType(TextField).at(1), 'wrong-password');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();
    expect(find.text('Invalid email or password.'), findsOneWidget);

    harness.repository.loginHandler = (email, password, device) async =>
        LoginAuthenticated(testSession(organisations: const [_orgA, _orgB]));
    await tester.enterText(find.byType(TextField).at(1), 'Correct-Horse-9');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Northpeak Studio'), findsOneWidget);
    expect(
      find.text('The Overview screen will be connected in later slices.'),
      findsOneWidget,
    );
  });

  testWidgets('shows a localised rate-limit message', (tester) async {
    final harness = _WidgetHarness();
    await harness.pumpApp(tester);
    harness.repository.loginHandler = (_, _, _) async {
      throw const AuthFailure(code: 'rate_limited', retryAfterSeconds: 42);
    };
    await tester.enterText(find.byType(TextField).at(0), 'sara@northpeak.dev');
    await tester.enterText(find.byType(TextField).at(1), 'wrong-password');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();

    expect(
      find.text('Too many attempts. Try again in 42 seconds.'),
      findsOneWidget,
    );
  });

  testWidgets('completes MFA code and recovery verification', (tester) async {
    final harness = _WidgetHarness();
    harness.repository.loginHandler = (_, _, _) async => LoginMfaRequired(
      MfaChallenge(
        challengeToken: 'challenge-1',
        expiresAt: DateTime.utc(2027, 1, 10, 10, 5),
        methods: const ['totp', 'recovery_code'],
      ),
    );
    await harness.pumpApp(tester);
    await tester.enterText(find.byType(TextField).at(0), 'sara@northpeak.dev');
    await tester.enterText(find.byType(TextField).at(1), 'Correct-Horse-9');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your code'), findsOneWidget);
    harness.repository.verifyMfaHandler = (challengeToken, code) async {
      expect(challengeToken, 'challenge-1');
      expect(code, '123456');
      return testSession();
    };
    await tester.enterText(find.byType(TextField), '123456');
    await tester.tap(find.widgetWithText(FilledButton, 'Verify and continue'));
    await tester.pumpAndSettle();

    expect(
      find.text('The Overview screen will be connected in later slices.'),
      findsOneWidget,
    );
  });

  testWidgets('completes MFA with a recovery code', (tester) async {
    final harness = _WidgetHarness();
    harness.repository.loginHandler = (_, _, _) async => LoginMfaRequired(
      MfaChallenge(
        challengeToken: 'challenge-1',
        expiresAt: DateTime.utc(2027, 1, 10, 10, 5),
        methods: const ['totp', 'recovery_code'],
      ),
    );
    await harness.pumpApp(tester);
    await tester.enterText(find.byType(TextField).at(0), 'sara@northpeak.dev');
    await tester.enterText(find.byType(TextField).at(1), 'Correct-Horse-9');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Use a recovery code'));
    await tester.pumpAndSettle();
    harness.repository.verifyRecoveryHandler =
        (challengeToken, recovery) async {
          expect(recovery, 'ABCD-1234-EFGH');
          return testSession();
        };
    await tester.enterText(find.byType(TextField), 'ABCD-1234-EFGH');
    await tester.tap(find.widgetWithText(FilledButton, 'Verify recovery code'));
    await tester.pumpAndSettle();

    expect(
      find.text('The Overview screen will be connected in later slices.'),
      findsOneWidget,
    );
  });

  testWidgets('requests a password reset with a generic response', (
    tester,
  ) async {
    final harness = _WidgetHarness();
    await harness.pumpApp(tester);
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();

    expect(find.text('Reset your password'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'sara@northpeak.dev');
    await tester.tap(find.widgetWithText(FilledButton, 'Send reset link'));
    await tester.pumpAndSettle();

    expect(harness.repository.forgotCalls, 1);
    expect(
      find.text('If that address has an account, a link is on its way.'),
      findsOneWidget,
    );
  });

  testWidgets('reset password validates and submits', (tester) async {
    final harness = _WidgetHarness();
    await harness.pumpScreen(
      tester,
      const ResetPasswordScreen(token: 'reset-token-1234567890'),
    );
    expect(find.text('Choose a new password'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'short');
    await tester.enterText(find.byType(TextField).at(1), 'different');
    await tester.tap(find.widgetWithText(FilledButton, 'Set new password'));
    await tester.pumpAndSettle();
    expect(find.text('Use at least 12 characters.'), findsWidgets);
    expect(find.text('Passwords do not match.'), findsOneWidget);

    await tester.enterText(
      find.byType(TextField).at(0),
      'Another-Correct-Horse-10',
    );
    await tester.enterText(
      find.byType(TextField).at(1),
      'Another-Correct-Horse-10',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Set new password'));
    await tester.pumpAndSettle();

    expect(harness.repository.resetCalls, 1);
    expect(harness.repository.lastResetPassword, 'Another-Correct-Horse-10');
    expect(find.text('Password updated'), findsOneWidget);
  });

  testWidgets('previews and accepts an invitation', (tester) async {
    final harness = _WidgetHarness();
    harness.repository.previewHandler = (_) async => InvitationPreview(
      organizationName: 'Northpeak Studio',
      inviterName: 'Owner Person',
      email: 'sara@northpeak.dev',
      role: OrgRole.responder,
      expiresAt: DateTime.utc(2027, 1, 12),
    );
    harness.repository.acceptHandler =
        (token, fullName, password, device) async {
          expect(token, 'invite-token-1234567890');
          return testSession(
            organisations: const [_orgB],
            activeOrganisationId: _orgB.organizationId,
          );
        };

    await tester.pumpWidget(
      harness.scope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ReliabilityTheme.dark(),
          home: Consumer(
            builder: (context, ref, child) {
              final state = ref.watch(authControllerProvider).value;
              if (state?.phase == AuthPhase.authenticated) {
                return const Text('AUTHENTICATED');
              }
              return child!;
            },
            child: const AcceptInvitationScreen(
              token: 'invite-token-1234567890',
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Join Northpeak Studio'), findsOneWidget);
    expect(find.text('Owner Person invited you as Responder'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Sara Ahmed');
    await tester.enterText(
      find.byType(TextField).at(2),
      'Another-Correct-Horse-10',
    );
    final acceptButton = find.widgetWithText(
      FilledButton,
      'Accept and continue',
    );
    await tester.ensureVisible(acceptButton);
    await tester.pumpAndSettle();
    await tester.tap(acceptButton);
    await tester.pumpAndSettle();

    expect(harness.repository.acceptCalls, 1);
    expect(find.text('AUTHENTICATED'), findsOneWidget);
  });

  testWidgets('shows expired invitation state', (tester) async {
    final harness = _WidgetHarness();
    harness.repository.previewHandler = (_) async {
      throw const AuthFailure(code: 'invitation_expired');
    };
    await harness.pumpScreen(
      tester,
      const AcceptInvitationScreen(token: 'invite-token-1234567890'),
    );

    expect(find.text('Invitation unavailable'), findsOneWidget);
  });

  testWidgets('switches organisation and clears cached data', (tester) async {
    final harness = _WidgetHarness(
      store: FakeAuthTokenStore(
        refreshToken: 'refresh-token-1',
        activeOrganisationId: _orgA.organizationId,
      ),
    );
    harness.repository.refreshHandler = (_) async => testTokens(
      accessToken: 'access-token-2',
      refreshToken: 'refresh-token-2',
    );
    harness.repository.fetchProfileHandler = (_) async =>
        ProfileSnapshot(user: testUser(), organisations: const [_orgA, _orgB]);
    await harness.pumpApp(tester);
    expect(find.text('Northpeak Studio'), findsOneWidget);

    await tester.tap(find.text('Northpeak Studio'));
    await tester.pumpAndSettle();
    expect(find.text('Organisations'), findsOneWidget);
    expect(find.text('Orbit Labs'), findsOneWidget);

    await tester.tap(find.text('Orbit Labs'));
    await tester.pumpAndSettle();
    expect(harness.cleaner.clearCount, 1);
    expect(harness.store.activeOrganisationId, _orgB.organizationId);
    expect(find.text('Orbit Labs'), findsOneWidget);
  });

  testWidgets('handles session expiry by returning to sign in with notice', (
    tester,
  ) async {
    final harness = _WidgetHarness(
      store: FakeAuthTokenStore(refreshToken: 'refresh-token-1'),
    );
    harness.repository.refreshHandler = (_) async => testTokens();
    harness.repository.fetchProfileHandler = (_) async =>
        ProfileSnapshot(user: testUser(), organisations: const [_orgA]);
    await harness.pumpApp(tester);
    expect(find.text('Northpeak Studio'), findsOneWidget);

    harness.events.notifySessionExpired();
    await tester.pumpAndSettle();

    expect(find.text('Sign in again'), findsOneWidget);
    expect(
      find.text('Your session ended. Sign in to continue.'),
      findsOneWidget,
    );
    expect(harness.store.refreshToken, isNull);
    expect(harness.cleaner.clearCount, 1);
  });

  testWidgets('handles access removed and lets the user switch organisation', (
    tester,
  ) async {
    final harness = _WidgetHarness(
      store: FakeAuthTokenStore(refreshToken: 'refresh-token-1'),
    );
    harness.repository.refreshHandler = (_) async => testTokens();
    harness.repository.fetchProfileHandler = (_) async =>
        ProfileSnapshot(user: testUser(), organisations: const [_orgA, _orgB]);
    await harness.pumpApp(tester);
    expect(find.text('Northpeak Studio'), findsOneWidget);

    harness.repository.fetchProfileHandler = (_) async =>
        ProfileSnapshot(user: testUser(), organisations: const [_orgB]);
    harness.events.notifyAccessRemoved();
    await tester.pumpAndSettle();

    expect(find.text('You cannot open this'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Switch organisation'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Orbit Labs'));
    await tester.pumpAndSettle();

    expect(find.text('Orbit Labs'), findsOneWidget);
    expect(
      find.text('The Overview screen will be connected in later slices.'),
      findsOneWidget,
    );
  });

  testWidgets('sign-in screen meets tap target and label guidelines', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    final harness = _WidgetHarness();
    await harness.pumpApp(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    handle.dispose();
  });
}
