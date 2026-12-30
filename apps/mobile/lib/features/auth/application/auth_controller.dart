import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/auth_environment_ports.dart';
import '../domain/auth_failure.dart';
import '../domain/auth_models.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_state.dart';
import '../domain/auth_token_store.dart';
import '../domain/organisation_membership.dart';
import 'auth_event_sink.dart';
import 'auth_token_manager.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  throw UnimplementedError('authRepositoryProvider must be overridden.');
});

final authTokenStoreProvider = Provider<AuthTokenStore>((ref) {
  throw UnimplementedError('authTokenStoreProvider must be overridden.');
});

final deviceInfoProvider = Provider<DeviceInfoProvider>((ref) {
  throw UnimplementedError('deviceInfoProvider must be overridden.');
});

final orgDataCleanerProvider = Provider<OrgScopedDataCleaner>((ref) {
  throw UnimplementedError('orgDataCleanerProvider must be overridden.');
});

final pendingActionGuardProvider = Provider<PendingActionGuard>((ref) {
  return const _NoPendingActionsGuard();
});

class _NoPendingActionsGuard implements PendingActionGuard {
  const _NoPendingActionsGuard();

  @override
  Future<bool> hasPendingActions() async => false;
}

final authClockProvider = Provider<AuthClock>((ref) {
  throw UnimplementedError('authClockProvider must be overridden.');
});

final authEventSinkProvider = Provider<AuthEventSink>((ref) {
  return AuthEventSink();
});

final authTokenManagerProvider = Provider<AuthTokenManager>((ref) {
  return AuthTokenManager(
    ref.watch(authRepositoryProvider),
    ref.watch(authTokenStoreProvider),
    ref.watch(authClockProvider),
  );
});

final authControllerProvider = AsyncNotifierProvider<AuthController, AuthState>(
  AuthController.new,
  retry: (retryCount, error) => null,
);

class AuthController extends AsyncNotifier<AuthState> {
  late AuthRepository _repository;
  late AuthTokenStore _store;
  late DeviceInfoProvider _deviceInfo;
  late OrgScopedDataCleaner _cacheCleaner;
  late PendingActionGuard _pendingActions;
  late AuthTokenManager _tokens;
  late AuthEventSink _events;

  @override
  Future<AuthState> build() async {
    _repository = ref.watch(authRepositoryProvider);
    _store = ref.watch(authTokenStoreProvider);
    _deviceInfo = ref.watch(deviceInfoProvider);
    _cacheCleaner = ref.watch(orgDataCleanerProvider);
    _pendingActions = ref.watch(pendingActionGuardProvider);
    _tokens = ref.watch(authTokenManagerProvider);
    _events = ref.watch(authEventSinkProvider);

    _events.bind(
      onSessionExpired: () {
        unawaited(handleSessionExpired());
      },
      onAccessRemoved: () {
        unawaited(handleAccessRemoved());
      },
    );
    ref.onDispose(_events.unbind);

    return _restoreSession();
  }

  Future<AuthState> _restoreSession() async {
    final storedRefresh = await _store.readRefreshToken();
    if (storedRefresh == null) {
      return const AuthState.signedOut();
    }
    try {
      final tokens = await _tokens.refreshTokens();
      final profile = await _repository.fetchProfile(tokens.accessToken);
      final persistedOrganisationId = await _store.readActiveOrganisationId();
      final activeOrganisationId = _pickOrganisation(
        profile.organisations,
        persistedOrganisationId,
        null,
      );
      if (activeOrganisationId != null) {
        await _store.writeActiveOrganisationId(activeOrganisationId);
      }
      return AuthState.authenticated(
        user: profile.user,
        organisations: profile.organisations,
        activeOrganisationId: activeOrganisationId,
      );
    } on AuthFailure catch (failure) {
      if (failure.isSessionExpired) {
        await _tokens.clearSession();
        await _cacheCleaner.clearOrganisationScopedData();
        return const AuthState.signedOut(notice: AuthNotice.sessionExpired);
      }
      rethrow;
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    final device = await _deviceInfo.currentDevice();
    final outcome = await _repository.login(
      email: email.trim().toLowerCase(),
      password: password,
      device: device,
    );
    switch (outcome) {
      case LoginAuthenticated(:final session):
        await _applySession(session, preferPersistedOrganisation: true);
      case LoginMfaRequired(:final challenge):
        state = AsyncData(AuthState.mfaRequired(challenge: challenge));
    }
  }

  Future<void> verifyMfa(String code) async {
    final challenge = _requireChallenge();
    try {
      final session = await _repository.verifyMfa(
        challengeToken: challenge.challengeToken,
        code: code,
      );
      await _applySession(session, preferPersistedOrganisation: true);
    } on AuthFailure catch (failure) {
      if (failure.code == 'invalid_mfa_challenge' ||
          failure.code == 'mfa_not_enabled') {
        state = const AsyncData(
          AuthState.signedOut(notice: AuthNotice.sessionExpired),
        );
      }
      rethrow;
    }
  }

  Future<void> verifyRecoveryCode(String recoveryCode) async {
    final challenge = _requireChallenge();
    try {
      final session = await _repository.verifyRecoveryCode(
        challengeToken: challenge.challengeToken,
        recoveryCode: recoveryCode.trim(),
      );
      await _applySession(session, preferPersistedOrganisation: true);
    } on AuthFailure catch (failure) {
      if (failure.code == 'invalid_mfa_challenge' ||
          failure.code == 'mfa_not_enabled') {
        state = const AsyncData(
          AuthState.signedOut(notice: AuthNotice.sessionExpired),
        );
      }
      rethrow;
    }
  }

  Future<void> forgotPassword(String email) {
    return _repository.requestPasswordReset(email.trim().toLowerCase());
  }

  void returnToSignIn() {
    final current = state.value;
    if (current?.phase == AuthPhase.mfaRequired) {
      state = const AsyncData(AuthState.signedOut());
    }
  }

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) {
    return _repository.resetPassword(token: token, newPassword: newPassword);
  }

  Future<InvitationPreview> fetchInvitationPreview(String token) {
    return _repository.fetchInvitationPreview(token);
  }

  Future<void> acceptInvitation({
    required String token,
    required String fullName,
    required String password,
  }) async {
    final device = await _deviceInfo.currentDevice();
    final session = await _repository.acceptInvitation(
      token: token,
      fullName: fullName.trim(),
      password: password,
      device: device,
    );
    await _applySession(session, preferPersistedOrganisation: false);
  }

  Future<void> switchOrganisation(String organisationId) async {
    final current = state.value;
    if (current == null ||
        (current.phase != AuthPhase.authenticated &&
            current.phase != AuthPhase.accessRemoved) ||
        current.user == null) {
      throw const AuthFailure(
        code: 'unauthenticated',
        message: 'Authentication required',
      );
    }
    final membership = current.organisations.where(
      (organisation) => organisation.organizationId == organisationId,
    );
    if (membership.isEmpty) {
      throw const AuthFailure(
        code: 'forbidden',
        message: 'Organisation not available',
      );
    }
    if (current.activeOrganisationId == organisationId &&
        current.phase == AuthPhase.authenticated) {
      return;
    }
    if (await _pendingActions.hasPendingActions()) {
      throw const AuthFailure(code: 'pending_acknowledgement');
    }
    await _cacheCleaner.clearOrganisationScopedData();
    await _store.writeActiveOrganisationId(organisationId);
    state = AsyncData(
      AuthState.authenticated(
        user: current.user!,
        organisations: current.organisations,
        activeOrganisationId: organisationId,
      ),
    );
  }

  Future<void> signOut() async {
    if (await _pendingActions.hasPendingActions()) {
      throw const AuthFailure(code: 'pending_acknowledgement');
    }
    final refreshToken = await _store.readRefreshToken();
    if (refreshToken != null) {
      try {
        await _repository.logout(refreshToken);
      } on Object {
        // Local sign-out must still clear the device when the network is down.
      }
    }
    await _tokens.clearSession();
    await _cacheCleaner.clearOrganisationScopedData();
    state = const AsyncData(AuthState.signedOut());
  }

  Future<void> handleSessionExpired() async {
    final current = state.value;
    if (current?.phase == AuthPhase.signedOut &&
        current?.notice == AuthNotice.sessionExpired) {
      return;
    }
    await _tokens.clearSession();
    await _cacheCleaner.clearOrganisationScopedData();
    state = const AsyncData(
      AuthState.signedOut(notice: AuthNotice.sessionExpired),
    );
  }

  Future<void> handleAccessRemoved() async {
    final current = state.value;
    if (current == null ||
        current.phase == AuthPhase.signedOut ||
        current.phase == AuthPhase.restoring) {
      return;
    }
    await _cacheCleaner.clearOrganisationScopedData();
    var user = current.user;
    var organisations = current.organisations;
    var activeOrganisationId = current.activeOrganisationId;

    if (user != null) {
      try {
        final accessToken = await _tokens.ensureAccessToken();
        if (accessToken != null) {
          final profile = await _repository.fetchProfile(accessToken);
          user = profile.user;
          organisations = profile.organisations;
          if (activeOrganisationId != null &&
              !organisations.any(
                (organisation) =>
                    organisation.organizationId == activeOrganisationId,
              )) {
            activeOrganisationId = organisations.isEmpty
                ? null
                : organisations.first.organizationId;
          }
          if (activeOrganisationId != null) {
            await _store.writeActiveOrganisationId(activeOrganisationId);
          } else {
            await _store.deleteActiveOrganisationId();
          }
        }
      } on AuthFailure catch (failure) {
        if (failure.isSessionExpired) {
          await handleSessionExpired();
          return;
        }
      } on Object {
        // Keep the current membership list so the user can still switch away.
      }
    }

    final resolvedUser = user;
    if (resolvedUser == null) {
      await handleSessionExpired();
      return;
    }
    state = AsyncData(
      AuthState.accessRemoved(
        user: resolvedUser,
        organisations: organisations,
        activeOrganisationId: activeOrganisationId,
      ),
    );
  }

  Future<void> _applySession(
    AuthSession session, {
    required bool preferPersistedOrganisation,
  }) async {
    await _tokens.setSessionTokens(session.tokens);
    final persisted = preferPersistedOrganisation
        ? await _store.readActiveOrganisationId()
        : null;
    final activeOrganisationId = _pickOrganisation(
      session.organisations,
      persisted,
      session.activeOrganisationId,
    );
    if (activeOrganisationId != null) {
      await _store.writeActiveOrganisationId(activeOrganisationId);
    } else {
      await _store.deleteActiveOrganisationId();
    }
    state = AsyncData(
      AuthState.authenticated(
        user: session.user,
        organisations: session.organisations,
        activeOrganisationId: activeOrganisationId,
      ),
    );
  }

  MfaChallenge _requireChallenge() {
    final current = state.value;
    final challenge = current?.mfaChallenge;
    if (current?.phase != AuthPhase.mfaRequired || challenge == null) {
      throw const AuthFailure(
        code: 'invalid_mfa_challenge',
        message: 'Sign in again to continue',
      );
    }
    return challenge;
  }

  String? _pickOrganisation(
    List<OrganisationMembership> organisations,
    String? persistedId,
    String? serverId,
  ) {
    if (persistedId != null &&
        organisations.any(
          (organisation) => organisation.organizationId == persistedId,
        )) {
      return persistedId;
    }
    if (serverId != null &&
        organisations.any(
          (organisation) => organisation.organizationId == serverId,
        )) {
      return serverId;
    }
    return organisations.isEmpty ? null : organisations.first.organizationId;
  }
}
