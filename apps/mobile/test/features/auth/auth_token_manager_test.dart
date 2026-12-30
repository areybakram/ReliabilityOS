import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/features/auth/application/auth_token_manager.dart';
import 'package:reliabilityos_mobile/features/auth/domain/auth_failure.dart';

import 'fakes.dart';

void main() {
  test(
    'single-flight refresh shares one backend call and rotates storage',
    () async {
      final completer = Completer<void>();
      final repository = FakeAuthRepository()
        ..refreshHandler = (refreshToken) async {
          await completer.future;
          return testTokens(
            accessToken: 'access-token-2',
            refreshToken: 'refresh-token-2',
          );
        };
      final store = FakeAuthTokenStore(
        refreshToken: 'refresh-token-1',
        activeOrganisationId: 'org-1',
      );
      final clock = FakeAuthClock();
      final manager = AuthTokenManager(repository, store, clock);

      final first = manager.refreshTokens();
      final second = manager.refreshTokens();
      completer.complete();
      final results = await Future.wait([first, second]);

      expect(repository.refreshCalls, 1);
      expect(results[0].accessToken, 'access-token-2');
      expect(results[1].refreshToken, 'refresh-token-2');
      expect(manager.accessToken, 'access-token-2');
      expect(store.refreshToken, 'refresh-token-2');
      expect(store.activeOrganisationId, 'org-1');
    },
  );

  test(
    'expired access token triggers refresh; valid token is reused',
    () async {
      final repository = FakeAuthRepository()
        ..refreshHandler = (_) async => testTokens(
          accessToken: 'access-token-2',
          refreshToken: 'refresh-token-2',
        );
      final store = FakeAuthTokenStore(refreshToken: 'refresh-token-1');
      final clock = FakeAuthClock();
      final manager = AuthTokenManager(repository, store, clock);
      await manager.setSessionTokens(
        testTokens(
          accessToken: 'access-token-1',
          refreshToken: 'refresh-token-1',
          accessExpiresAt: DateTime.utc(2027, 1, 10, 10, 5),
        ),
      );

      expect(await manager.ensureAccessToken(), 'access-token-1');
      expect(repository.refreshCalls, 0);

      clock.advance(const Duration(minutes: 6));
      expect(await manager.ensureAccessToken(), 'access-token-2');
      expect(repository.refreshCalls, 1);
    },
  );

  test('session expiry clears stored refresh token and memory token', () async {
    final repository = FakeAuthRepository()
      ..refreshHandler = (_) async {
        throw const AuthFailure(code: 'session_expired');
      };
    final store = FakeAuthTokenStore(
      refreshToken: 'refresh-token-1',
      activeOrganisationId: 'org-1',
    );
    final manager = AuthTokenManager(repository, store, FakeAuthClock());

    await expectLater(
      manager.refreshTokens(),
      throwsA(
        isA<AuthFailure>().having(
          (failure) => failure.code,
          'code',
          'session_expired',
        ),
      ),
    );
    expect(store.refreshToken, isNull);
    expect(store.activeOrganisationId, isNull);
    expect(manager.accessToken, isNull);
    expect(await manager.ensureAccessToken(), isNull);
  });
}
