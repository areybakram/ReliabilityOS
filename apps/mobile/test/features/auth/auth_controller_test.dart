import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/features/auth/application/auth_controller.dart';
import 'package:reliabilityos_mobile/features/auth/application/auth_event_sink.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_failure.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_models.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_state.dart';
import 'package:reliabilityos_mobile/features/auth/domain/organisation_membership.dart';

import 'fakes.dart';

class _Harness {
  _Harness({
    FakeAuthRepository? repository,
    FakeAuthTokenStore? store,
    FakeOrgScopedDataCleaner? cleaner,
    FakeDeviceInfoProvider? device,
    FakeAuthClock? clock,
    FakePendingActionGuard? pendingGuard,
  }) : repository = repository ?? FakeAuthRepository(),
       store = store ?? FakeAuthTokenStore(),
       cleaner = cleaner ?? FakeOrgScopedDataCleaner(),
       device = device ?? FakeDeviceInfoProvider(),
       clock = clock ?? FakeAuthClock(),
       pendingGuard = pendingGuard ?? FakePendingActionGuard(),
       events = AuthEventSink() {
    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(this.repository),
        authTokenStoreProvider.overrideWithValue(this.store),
        deviceInfoProvider.overrideWithValue(this.device),
        orgDataCleanerProvider.overrideWithValue(this.cleaner),
        authClockProvider.overrideWithValue(this.clock),
        authEventSinkProvider.overrideWithValue(events),
        pendingActionGuardProvider.overrideWithValue(this.pendingGuard),
      ],
    );
    addTearDown(container.dispose);
  }

  final FakeAuthRepository repository;
  final FakeAuthTokenStore store;
  final FakeOrgScopedDataCleaner cleaner;
  final FakeDeviceInfoProvider device;
  final FakeAuthClock clock;
  final FakePendingActionGuard pendingGuard;
  final AuthEventSink events;
  late final ProviderContainer container;

  Future<AuthState> restore() async {
    return container.read(authControllerProvider.future);
  }

  AuthState get state => container.read(authControllerProvider).value!;

  AuthController get controller =>
      container.read(authControllerProvider.notifier);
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

void main() {
  test('restores signed-out state when no refresh token is stored', () async {
    final harness = _Harness();
    final state = await harness.restore();

    expect(state.phase, AuthPhase.signedOut);
    expect(harness.repository.refreshCalls, 0);
  });

  test(
    'restores session from refresh token and preserves active organisation',
    () async {
      final harness = _Harness(
        store: FakeAuthTokenStore(
          refreshToken: 'refresh-token-1',
          activeOrganisationId: _orgB.organizationId,
        ),
      );
      harness.repository.refreshHandler = (_) async => testTokens(
        accessToken: 'access-token-2',
        refreshToken: 'refresh-token-2',
      );
      harness.repository.fetchProfileHandler = (accessToken) async {
        expect(accessToken, 'access-token-2');
        return ProfileSnapshot(
          user: testUser(),
          organisations: const [_orgA, _orgB],
        );
      };

      final state = await harness.restore();
      expect(state.phase, AuthPhase.authenticated);
      expect(state.activeOrganisationId, _orgB.organizationId);
      expect(harness.store.refreshToken, 'refresh-token-2');
      expect(harness.repository.refreshCalls, 1);
    },
  );

  test(
    'expired stored session clears data and shows session-expired notice',
    () async {
      final harness = _Harness(
        store: FakeAuthTokenStore(
          refreshToken: 'refresh-token-1',
          activeOrganisationId: _orgA.organizationId,
        ),
      );
      harness.repository.refreshHandler = (_) async {
        throw const AuthFailure(code: 'session_expired');
      };

      final state = await harness.restore();
      expect(state.phase, AuthPhase.signedOut);
      expect(state.notice, AuthNotice.sessionExpired);
      expect(harness.store.refreshToken, isNull);
      expect(harness.cleaner.clearCount, 1);
    },
  );

  test('signs in, stores refresh token and normalises email', () async {
    final harness = _Harness();
    await harness.restore();
    harness.repository.loginHandler = (email, password, device) async {
      expect(email, 'sara@northpeak.dev');
      expect(password, 'Correct-Horse-Battery-9');
      expect(device.installationId, isNotEmpty);
      return LoginAuthenticated(
        testSession(organisations: const [_orgA, _orgB]),
      );
    };

    await harness.controller.signIn(
      email: ' Sara@Northpeak.dev ',
      password: 'Correct-Horse-Battery-9',
    );

    expect(harness.state.phase, AuthPhase.authenticated);
    expect(harness.state.activeOrganisationId, _orgA.organizationId);
    expect(harness.store.refreshToken, 'refresh-token-1');
    expect(harness.store.activeOrganisationId, _orgA.organizationId);
    expect(harness.repository.lastLoginEmail, 'sara@northpeak.dev');
  });

  test('handles MFA challenge and verification', () async {
    final harness = _Harness();
    await harness.restore();
    harness.repository.loginHandler = (_, _, _) async => LoginMfaRequired(
      MfaChallenge(
        challengeToken: 'challenge-1',
        expiresAt: _challengeExpiry,
        methods: const ['totp', 'recovery_code'],
      ),
    );
    harness.repository.verifyMfaHandler = (challengeToken, code) async {
      expect(challengeToken, 'challenge-1');
      expect(code, '123456');
      return testSession();
    };

    await harness.controller.signIn(
      email: 'sara@northpeak.dev',
      password: 'Correct-Horse-Battery-9',
    );
    expect(harness.state.phase, AuthPhase.mfaRequired);

    await harness.controller.verifyMfa('123456');
    expect(harness.state.phase, AuthPhase.authenticated);
  });

  test(
    'switching organisation clears cached data and persists selection',
    () async {
      final harness = _Harness();
      await harness.restore();
      harness.repository.loginHandler = (_, _, _) async =>
          LoginAuthenticated(testSession(organisations: const [_orgA, _orgB]));
      await harness.controller.signIn(
        email: 'sara@northpeak.dev',
        password: 'Correct-Horse-Battery-9',
      );

      await harness.controller.switchOrganisation(_orgB.organizationId);
      expect(harness.state.activeOrganisationId, _orgB.organizationId);
      expect(harness.store.activeOrganisationId, _orgB.organizationId);
      expect(harness.cleaner.clearCount, 1);

      await harness.controller.switchOrganisation(_orgB.organizationId);
      expect(harness.cleaner.clearCount, 1);
    },
  );

  test(
    'sign out revokes refresh token, clears secure storage and cache',
    () async {
      final harness = _Harness();
      await harness.restore();
      harness.repository.loginHandler = (_, _, _) async =>
          LoginAuthenticated(testSession());
      await harness.controller.signIn(
        email: 'sara@northpeak.dev',
        password: 'Correct-Horse-Battery-9',
      );

      await harness.controller.signOut();
      expect(harness.repository.logoutCalls, 1);
      expect(harness.repository.lastLogoutToken, 'refresh-token-1');
      expect(harness.store.refreshToken, isNull);
      expect(harness.store.activeOrganisationId, isNull);
      expect(harness.cleaner.clearCount, 1);
      expect(harness.state.phase, AuthPhase.signedOut);
    },
  );

  test('sign out still clears local data when the network fails', () async {
    final harness = _Harness();
    await harness.restore();
    harness.repository.loginHandler = (_, _, _) async =>
        LoginAuthenticated(testSession());
    await harness.controller.signIn(
      email: 'sara@northpeak.dev',
      password: 'Correct-Horse-Battery-9',
    );
    harness.repository.logoutHandler = (_) async {
      throw const AuthFailure(code: 'network_error');
    };

    await harness.controller.signOut();
    expect(harness.store.refreshToken, isNull);
    expect(harness.state.phase, AuthPhase.signedOut);
  });

  test('delegates password reset and invitation flows', () async {
    final harness = _Harness();
    await harness.restore();
    harness.repository.forgotHandler = (email) async {
      expect(email, 'sara@northpeak.dev');
    };
    harness.repository.resetHandler = (token, password) async {
      expect(token, 'reset-token');
      expect(password, 'Another-Correct-Horse-10');
    };
    harness.repository.previewHandler = (token) async {
      expect(token, 'invite-token');
      return InvitationPreview(
        organizationName: 'Northpeak Studio',
        inviterName: 'Owner Person',
        email: 'sara@northpeak.dev',
        role: OrgRole.responder,
        expiresAt: DateTime.utc(2027, 1, 12),
      );
    };
    harness.repository.acceptHandler =
        (token, fullName, password, device) async {
          expect(token, 'invite-token');
          expect(fullName, 'Sara Ahmed');
          return testSession(
            organisations: const [_orgB, _orgA],
            activeOrganisationId: _orgB.organizationId,
          );
        };

    await harness.controller.forgotPassword(' Sara@Northpeak.dev ');
    await harness.controller.resetPassword(
      token: 'reset-token',
      newPassword: 'Another-Correct-Horse-10',
    );
    final preview = await harness.controller.fetchInvitationPreview(
      'invite-token',
    );
    expect(preview.organizationName, 'Northpeak Studio');

    await harness.controller.acceptInvitation(
      token: 'invite-token',
      fullName: ' Sara Ahmed ',
      password: 'Another-Correct-Horse-10',
    );
    expect(harness.state.phase, AuthPhase.authenticated);
    expect(harness.state.activeOrganisationId, _orgB.organizationId);
    expect(harness.store.activeOrganisationId, _orgB.organizationId);
  });

  test('session-expired event signs out and clears cache', () async {
    final harness = _Harness();
    await harness.restore();
    harness.repository.loginHandler = (_, _, _) async =>
        LoginAuthenticated(testSession());
    await harness.controller.signIn(
      email: 'sara@northpeak.dev',
      password: 'Correct-Horse-Battery-9',
    );

    harness.events.notifySessionExpired();
    await pumpEventQueue(times: 20);

    expect(harness.state.phase, AuthPhase.signedOut);
    expect(harness.state.notice, AuthNotice.sessionExpired);
    expect(harness.store.refreshToken, isNull);
    expect(harness.cleaner.clearCount, 1);
  });

  test(
    'access-removed event refreshes profile and allows switching away',
    () async {
      final harness = _Harness();
      await harness.restore();
      harness.repository.loginHandler = (_, _, _) async =>
          LoginAuthenticated(testSession(organisations: const [_orgA, _orgB]));
      harness.repository.fetchProfileHandler = (_) async =>
          ProfileSnapshot(user: testUser(), organisations: const [_orgB]);
      await harness.controller.signIn(
        email: 'sara@northpeak.dev',
        password: 'Correct-Horse-Battery-9',
      );
      harness.store.refreshToken = 'refresh-token-1';
      harness.repository.refreshHandler = (_) async => testTokens(
        accessToken: 'access-token-2',
        refreshToken: 'refresh-token-2',
      );

      harness.events.notifyAccessRemoved();
      await pumpEventQueue(times: 30);

      expect(harness.state.phase, AuthPhase.accessRemoved);
      expect(harness.cleaner.clearCount, 1);
      expect(harness.state.organisations.map((org) => org.organizationId), [
        _orgB.organizationId,
      ]);

      await harness.controller.switchOrganisation(_orgB.organizationId);
      expect(harness.state.phase, AuthPhase.authenticated);
      expect(harness.state.activeOrganisationId, _orgB.organizationId);
    },
  );

  test(
    'pending acknowledgement blocks organisation switch and sign out',
    () async {
      final guard = FakePendingActionGuard(pending: true);
      final harness = _Harness(pendingGuard: guard);
      await harness.restore();
      harness.repository.loginHandler = (_, _, _) async =>
          LoginAuthenticated(testSession(organisations: const [_orgA, _orgB]));
      await harness.controller.signIn(
        email: 'sara@northpeak.dev',
        password: 'Correct-Horse-Battery-9',
      );

      await expectLater(
        harness.controller.switchOrganisation(_orgB.organizationId),
        throwsA(
          isA<AuthFailure>().having(
            (failure) => failure.code,
            'code',
            'pending_acknowledgement',
          ),
        ),
      );
      expect(harness.state.activeOrganisationId, _orgA.organizationId);
      expect(harness.cleaner.clearCount, 0);

      await expectLater(
        harness.controller.signOut(),
        throwsA(
          isA<AuthFailure>().having(
            (failure) => failure.code,
            'code',
            'pending_acknowledgement',
          ),
        ),
      );
      expect(harness.state.phase, AuthPhase.authenticated);
      expect(harness.repository.logoutCalls, 0);
      expect(harness.cleaner.clearCount, 0);

      guard.pending = false;
      await harness.controller.signOut();
      expect(harness.state.phase, AuthPhase.signedOut);
      expect(harness.cleaner.clearCount, 1);
    },
  );
}

final _challengeExpiry = DateTime.utc(2027, 1, 10, 10, 5);
