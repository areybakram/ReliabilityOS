import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:api_contracts/api_contracts.dart';
import 'package:dio/dio.dart';
import 'package:test/test.dart';

class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.responseBody);

  final Map<String, Object?> responseBody;
  RequestOptions? lastRequest;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = options;
    return ResponseBody.fromString(
      jsonEncode(responseBody),
      HttpStatus.ok,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('official contract contains implemented operations', () {
    final contract = File('openapi.yaml').readAsStringSync();

    expect(contract, contains('operationId: getAppVersionPolicy'));
    expect(contract, contains('/v1/auth/login'));
    expect(contract, contains('operationId: login'));
    expect(contract, contains('operationId: requestPasswordReset'));
    expect(contract, contains('operationId: resetPassword'));
    expect(contract, contains('operationId: getInvitationPreview'));
    expect(contract, contains('operationId: acceptInvitation'));
    expect(contract, contains('operationId: createInvitation'));
  });

  test('generated client deserializes the app version policy', () async {
    final adapter = _FakeAdapter({
      'serverNow': '2027-01-09T10:00:00.000Z',
      'platform': 'android',
      'minimumVersion': '0.1.0',
      'minimumBuild': 1,
      'recommendedVersion': '0.2.0',
      'updateUrl': 'https://updates.example.test/android',
      'webConsoleUrl': null,
    });
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
      ..httpClientAdapter = adapter;
    final api = AppApi(dio, standardSerializers);

    final response = await api.getAppVersionPolicy(
      platform: Platform.android,
      version: '0.1.0',
      build: 1,
    );

    expect(adapter.lastRequest?.uri.path, '/v1/app/version');
    expect(adapter.lastRequest?.queryParameters['platform'], 'android');
    expect(adapter.lastRequest?.queryParameters['version'], '0.1.0');
    expect(adapter.lastRequest?.queryParameters['build'], 1);
    expect(response.data?.minimumVersion, '0.1.0');
    expect(response.data?.minimumBuild, 1);
    expect(response.data?.recommendedVersion, '0.2.0');
    expect(response.data?.platform, Platform.android);
    expect(response.data?.webConsoleUrl, isNull);
  });
}
