import '../domain/app_build_info.dart';
import '../domain/app_update_decision.dart';
import '../domain/version_policy_repository.dart';

final class CheckAppVersion {
  const CheckAppVersion(this._repository);

  final VersionPolicyRepository _repository;

  Future<AppUpdateDecision> call(AppBuildInfo buildInfo) async {
    final policy = await _repository.fetchPolicy(buildInfo);
    final versionComparison = buildInfo.version.compareTo(
      policy.minimumVersion,
    );
    final updateRequired =
        versionComparison < 0 ||
        (versionComparison == 0 && buildInfo.buildNumber < policy.minimumBuild);

    return AppUpdateDecision(updateRequired: updateRequired, policy: policy);
  }
}
