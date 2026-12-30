import 'package:dio/dio.dart';

import '../application/auth_event_sink.dart';
import '../application/auth_token_manager.dart';
import '../domain/auth_failure.dart';

final class AuthHttpInterceptor extends Interceptor {
  AuthHttpInterceptor(this._tokenManager, this._dio, this._events);

  static const skipAuthKey = 'skipAuth';
  static const skipAuthRefreshKey = 'skipAuthRefresh';
  static const retriedKey = 'authRetried';

  final AuthTokenManager _tokenManager;
  final Dio _dio;
  final AuthEventSink _events;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra[skipAuthKey] == true) {
      handler.next(options);
      return;
    }
    try {
      final token = await _tokenManager.ensureAccessToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      handler.next(options);
    } on AuthFailure catch (failure) {
      if (failure.isSessionExpired) {
        _events.notifySessionExpired();
      }
      handler.reject(
        DioException(
          requestOptions: options,
          error: failure,
          type: DioExceptionType.unknown,
        ),
      );
    } on Object catch (error) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: error,
          type: DioExceptionType.unknown,
        ),
      );
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    final response = err.response;
    if (response == null) {
      handler.next(err);
      return;
    }

    if (response.statusCode == 403) {
      final data = response.data;
      if (data is Map && data['code'] == 'access_removed') {
        _events.notifyAccessRemoved();
      }
      handler.next(err);
      return;
    }

    if (response.statusCode != 401 ||
        request.extra[skipAuthRefreshKey] == true ||
        request.extra[retriedKey] == true) {
      handler.next(err);
      return;
    }

    try {
      final tokens = await _tokenManager.refreshTokens();
      final retryOptions = request.copyWith(
        headers: {
          ...request.headers,
          'Authorization': 'Bearer ${tokens.accessToken}',
        },
        extra: {...request.extra, retriedKey: true},
      );
      final retried = await _dio.fetch<dynamic>(retryOptions);
      handler.resolve(retried);
    } on AuthFailure catch (failure) {
      if (failure.isSessionExpired) {
        _events.notifySessionExpired();
      }
      handler.next(err);
    } on Object {
      handler.next(err);
    }
  }
}
