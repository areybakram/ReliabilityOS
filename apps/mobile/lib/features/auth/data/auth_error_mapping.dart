import 'package:dio/dio.dart';

import '../domain/auth_failure.dart';

AuthFailure mapDioFailure(DioException error) {
  final embedded = error.error;
  if (embedded is AuthFailure) {
    return embedded;
  }
  final response = error.response;
  if (response != null) {
    final data = response.data;
    String? code;
    String? message;
    int? retryAfterSeconds;
    if (data is Map) {
      final rawCode = data['code'];
      final rawMessage = data['message'];
      if (rawCode is String) {
        code = rawCode;
      }
      if (rawMessage is String) {
        message = rawMessage;
      }
      final details = data['details'];
      if (details is Map) {
        final rawRetry = details['retryAfterSeconds'];
        if (rawRetry is num) {
          retryAfterSeconds = rawRetry.toInt();
        }
      }
    }
    final resolvedCode =
        code ??
        switch (response.statusCode) {
          400 => 'validation_error',
          401 => 'unauthenticated',
          403 => 'forbidden',
          404 => 'not_found',
          409 => 'conflict',
          410 => 'gone',
          429 => 'rate_limited',
          _ => 'http_error',
        };
    return AuthFailure(
      code: resolvedCode,
      message: message ?? '',
      retryAfterSeconds: retryAfterSeconds,
    );
  }

  final code = switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => 'timeout',
    DioExceptionType.connectionError ||
    DioExceptionType.badCertificate => 'network_error',
    DioExceptionType.cancel => 'cancelled',
    _ => 'unexpected_error',
  };
  return AuthFailure(code: code, message: error.message ?? '');
}
