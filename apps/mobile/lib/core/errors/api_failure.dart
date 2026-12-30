import 'package:dio/dio.dart';

final class ApiFailure implements Exception {
  const ApiFailure({
    required this.code,
    this.message = '',
    this.statusCode,
    this.details,
    this.retryAfterSeconds,
  });

  final String code;
  final String message;
  final int? statusCode;
  final Map<String, dynamic>? details;
  final int? retryAfterSeconds;

  bool get isOffline => code == 'network_error' || code == 'timeout';

  bool get isTimeout => code == 'timeout';

  bool get isForbidden => code == 'forbidden';

  bool get isAccessRemoved => code == 'access_removed';

  bool get isUnauthenticated =>
      code == 'unauthenticated' || code == 'session_expired';

  bool get isNotFound =>
      code == 'not_found' ||
      code == 'incident_not_found' ||
      code == 'service_not_found' ||
      code == 'client_not_found' ||
      code == 'alert_not_found';

  bool get isVersionConflict => code == 'version_conflict';

  bool get isValidation =>
      code == 'validation_error' ||
      code == 'version_required' ||
      code == 'invalid_version' ||
      code == 'invalid_cursor' ||
      code == 'paging_unavailable';

  @override
  String toString() => 'ApiFailure($code)';
}

ApiFailure mapApiFailure(Object error) {
  if (error is ApiFailure) {
    return error;
  }
  if (error is! DioException) {
    return const ApiFailure(code: 'unexpected_error');
  }
  final response = error.response;
  if (response != null) {
    final data = response.data;
    String? code;
    String? message;
    int? retryAfterSeconds;
    Map<String, dynamic>? details;
    if (data is Map) {
      final rawCode = data['code'];
      final rawMessage = data['message'];
      if (rawCode is String) {
        code = rawCode;
      }
      if (rawMessage is String) {
        message = rawMessage;
      }
      final rawDetails = data['details'];
      if (rawDetails is Map) {
        details = <String, dynamic>{};
        rawDetails.forEach((key, value) {
          if (key is String) {
            details![key] = value;
          }
        });
        final rawRetry = details['retryAfterSeconds'];
        if (rawRetry is num) {
          retryAfterSeconds = rawRetry.toInt();
        }
      }
    }
    final statusCode = response.statusCode;
    final resolvedCode =
        code ??
        switch (statusCode) {
          400 => 'validation_error',
          401 => 'unauthenticated',
          403 => 'forbidden',
          404 => 'not_found',
          409 => 'conflict',
          410 => 'gone',
          429 => 'rate_limited',
          _ => 'http_error',
        };
    return ApiFailure(
      code: resolvedCode,
      message: message ?? '',
      statusCode: statusCode,
      details: details,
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
    DioExceptionType.badResponse => 'http_error',
    _ => 'unexpected_error',
  };
  return ApiFailure(code: code, message: error.message ?? '');
}
