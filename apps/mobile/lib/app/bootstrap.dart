import 'package:api_contracts/api_contracts.dart' as contract;
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/config/app_config.dart';
import '../core/config/app_environment.dart';
import '../features/system/application/version_gate_controller.dart';
import '../features/system/data/api_version_policy_repository.dart';
import '../features/system/data/package_info_app_build_info.dart';
import 'app.dart';

Future<void> bootstrap(AppEnvironment environment) async {
  WidgetsFlutterBinding.ensureInitialized();
  final config = AppConfig.fromEnvironment(environment);
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {Headers.acceptHeader: Headers.jsonContentType},
    ),
  );
  final api = contract.AppApi(dio, contract.standardSerializers);

  runApp(
    ProviderScope(
      overrides: [
        appBuildInfoProvider.overrideWith((ref) => readAppBuildInfo()),
        versionPolicyRepositoryProvider.overrideWithValue(
          ApiVersionPolicyRepository(api),
        ),
      ],
      child: const ReliabilityOsApp(),
    ),
  );
}
