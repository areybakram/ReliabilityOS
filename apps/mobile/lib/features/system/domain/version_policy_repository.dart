import 'app_build_info.dart';
import 'version_policy.dart';

abstract interface class VersionPolicyRepository {
  Future<VersionPolicy> fetchPolicy(AppBuildInfo buildInfo);
}
