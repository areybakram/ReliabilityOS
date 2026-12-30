import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/features/auth/application/auth_event_sink.dart';
import 'package:reliabilityos_mobile/features/auth/application/auth_token_manager.dart';
import 'package:reliabilityos_mobile/features/auth/data/auth_http_interceptor.dart';

import 'fakes.dart';

class _QueuedAdapter implements HttpClientAdapter {
  _QueuedAdapter(this.responses);

  final List<({int status, Map<String, Object?> body})> responses;
  final List<RequestOptions> requests = [];
  int _index = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options.copyWith());
    final entry =
        responses[_index < responses.length ? _index : responses.length - 1];
    _index++;
    return ResponseBody.fromString(
      jsonEncode(entry.body),
      entry.status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test(
    'refreshes once on 401 and retries the request with the new token',
    () async {
      final adapter = _QueuedAdapter([
        (status: 401, body: {'code': 'session_expired', 'message': 'expired'}),
        (status: 200, body: {'ok': true}),
      ]);
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = adapter;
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
      final events = AuthEventSink();
      dio.interceptors.add(AuthHttpInterceptor(manager, dio, events));

      final response = await dio.get<Map<String, dynamic>>('/v1/me');

      expect(response.statusCode, 200);
      expect(repository.refreshCalls, 1);
      expect(adapter.requests, hasLength(2));
      expect(
        adapter.requests[0].headers['Authorization'],
        'Bearer access-token-1',
      );
      expect(
        adapter.requests[1].headers['Authorization'],
        'Bearer access-token-2',
      );
      expect(store.refreshToken, 'refresh-token-2');
    },
  );

  test('notifies access removed on a 403 access_removed response', () async {
    final adapter = _QueuedAdapter([
      (status: 403, body: {'code': 'access_removed', 'message': 'gone'}),
    ]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
      ..httpClientAdapter = adapter;
    final repository = FakeAuthRepository();
    final store = FakeAuthTokenStore(refreshToken: 'refresh-token-1');
    final manager = AuthTokenManager(repository, store, FakeAuthClock());
    await manager.setSessionTokens(
      testTokens(
        accessToken: 'access-token-1',
        accessExpiresAt: DateTime.utc(2027, 1, 10, 10, 5),
      ),
    );
    final events = AuthEventSink();
    var removed = 0;
    events.bind(onSessionExpired: () {}, onAccessRemoved: () => removed++);
    dio.interceptors.add(AuthHttpInterceptor(manager, dio, events));

    await expectLater(dio.get<dynamic>('/v1/me'), throwsA(isA<DioException>()));
    expect(removed, 1);
    expect(repository.refreshCalls, 0);
  });

  test(
    'public auth requests skip bearer headers and refresh retries',
    () async {
      final adapter = _QueuedAdapter([
        (status: 401, body: {'code': 'invalid_credentials'}),
      ]);
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = adapter;
      final repository = FakeAuthRepository();
      final store = FakeAuthTokenStore(refreshToken: 'refresh-token-1');
      final manager = AuthTokenManager(repository, store, FakeAuthClock());
      await manager.setSessionTokens(
        testTokens(
          accessToken: 'access-token-1',
          accessExpiresAt: DateTime.utc(2027, 1, 10, 10, 5),
        ),
      );
      final events = AuthEventSink();
      dio.interceptors.add(AuthHttpInterceptor(manager, dio, events));

      await expectLater(
        dio.post<dynamic>(
          '/v1/auth/login',
          options: Options(
            extra: const {'skipAuth': true, 'skipAuthRefresh': true},
          ),
        ),
        throwsA(isA<DioException>()),
      );
      expect(adapter.requests.single.headers['Authorization'], isNull);
      expect(repository.refreshCalls, 0);
    },
  );
}
