import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/app_build_info.dart';
import '../domain/app_update_decision.dart';
import '../domain/version_policy_repository.dart';
import 'check_app_version.dart';

final appBuildInfoProvider = FutureProvider<AppBuildInfo>((ref) {
  throw UnimplementedError(
    'appBuildInfoProvider must be overridden at app startup.',
  );
});

final versionPolicyRepositoryProvider = Provider<VersionPolicyRepository>((
  ref,
) {
  throw UnimplementedError(
    'versionPolicyRepositoryProvider must be overridden at app startup.',
  );
});

final versionGateProvider =
    AsyncNotifierProvider<VersionGateController, AppUpdateDecision>(
      VersionGateController.new,
      retry: (retryCount, error) => null,
    );

class VersionGateController extends AsyncNotifier<AppUpdateDecision> {
  @override
  Future<AppUpdateDecision> build() async {
    final buildInfo = await ref.watch(appBuildInfoProvider.future);
    final repository = ref.watch(versionPolicyRepositoryProvider);
    return CheckAppVersion(repository)(buildInfo);
  }
}
