import 'package:api_contracts/api_contracts.dart' as contract;
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../core/config/app_config.dart';
import '../core/config/app_environment.dart';
import '../features/auth/application/auth_controller.dart';
import '../features/auth/application/auth_event_sink.dart';
import '../features/auth/application/auth_token_manager.dart';
import '../features/auth/data/api_auth_repository.dart';
import '../features/auth/data/auth_http_interceptor.dart';
import '../features/auth/data/device_info_provider.dart';
import '../features/auth/data/secure_auth_token_store.dart';
import '../features/auth/data/secure_org_scoped_data_cleaner.dart';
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
  final authApi = contract.AuthApi(dio, contract.standardSerializers);
  final meApi = contract.MeApi(dio, contract.standardSerializers);

  const storage = FlutterSecureStorage();
  final tokenStore = const SecureAuthTokenStore(storage);
  final authRepository = ApiAuthRepository(authApi, meApi);
  const authClock = SystemAuthClock();
  final events = AuthEventSink();
  final tokenManager = AuthTokenManager(authRepository, tokenStore, authClock);
  dio.interceptors.add(AuthHttpInterceptor(tokenManager, dio, events));
  final deviceInfo = PackageInfoDeviceInfoProvider(tokenStore);
  final cacheCleaner = const SecureStorageOrgScopedDataCleaner(storage);

  runApp(
    ProviderScope(
      overrides: [
        appBuildInfoProvider.overrideWith((ref) => readAppBuildInfo()),
        versionPolicyRepositoryProvider.overrideWithValue(
          ApiVersionPolicyRepository(api),
        ),
        authRepositoryProvider.overrideWithValue(authRepository),
        authTokenStoreProvider.overrideWithValue(tokenStore),
        authTokenManagerProvider.overrideWithValue(tokenManager),
        deviceInfoProvider.overrideWithValue(deviceInfo),
        orgDataCleanerProvider.overrideWithValue(cacheCleaner),
        authClockProvider.overrideWithValue(authClock),
        authEventSinkProvider.overrideWithValue(events),
      ],
      child: const ReliabilityOsApp(),
    ),
  );
}
