import 'package:api_contracts/api_contracts.dart' as contract;
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../core/cache/app_cache_cleaner.dart';
import '../core/cache/app_database.dart';
import '../core/cache/document_cache.dart';
import '../core/cache/pending_ack_store.dart';
import '../core/clock/app_clock.dart';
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
import '../features/catalog/application/catalog_providers.dart';
import '../features/catalog/data/api_catalog_repository.dart';
import '../features/incidents/application/incidents_providers.dart';
import '../features/incidents/data/api_incident_repository.dart';
import '../features/system/application/version_gate_controller.dart';
import '../features/system/data/api_version_policy_repository.dart';
import '../features/system/data/package_info_app_build_info.dart';
import 'app.dart';
import 'org_scoped_data_cleaner.dart';
import 'pending_action_guard.dart';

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
  final catalogApi = contract.CatalogApi(dio, contract.standardSerializers);
  final servicesApi = contract.ServicesApi(dio, contract.standardSerializers);
  final incidentsApi = contract.IncidentsApi(dio, contract.standardSerializers);

  const storage = FlutterSecureStorage();
  final tokenStore = const SecureAuthTokenStore(storage);
  final authRepository = ApiAuthRepository(authApi, meApi);
  const authClock = SystemAuthClock();
  final events = AuthEventSink();
  final tokenManager = AuthTokenManager(authRepository, tokenStore, authClock);
  dio.interceptors.add(AuthHttpInterceptor(tokenManager, dio, events));
  final deviceInfo = PackageInfoDeviceInfoProvider(tokenStore);
  final database = await AppDatabase.open();
  final cache = DocumentCache(database);
  final pendingAcks = PendingAckStore(database);
  final cacheCleaner = AppCacheCleaner(database);
  final orgCleaner = CompositeOrgScopedDataCleaner([
    const SecureStorageOrgScopedDataCleaner(storage),
    CacheOnlyCleaner(cacheCleaner),
  ]);
  final pendingGuard = AppPendingActionGuard(pendingAcks);
  const clock = SystemClock();
  final catalogRepository = ApiCatalogRepository(
    catalogApi,
    servicesApi,
    cache,
    clock,
  );
  final incidentRepository = ApiIncidentRepository(
    incidentsApi,
    cache,
    pendingAcks,
    clock,
  );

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
        orgDataCleanerProvider.overrideWithValue(orgCleaner),
        pendingActionGuardProvider.overrideWithValue(pendingGuard),
        authClockProvider.overrideWithValue(authClock),
        authEventSinkProvider.overrideWithValue(events),
        catalogClockProvider.overrideWithValue(clock),
        incidentClockProvider.overrideWithValue(clock),
        catalogRepositoryProvider.overrideWithValue(catalogRepository),
        incidentRepositoryProvider.overrideWithValue(incidentRepository),
      ],
      child: const ReliabilityOsApp(),
    ),
  );
}
