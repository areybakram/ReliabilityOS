import 'version_policy.dart';

final class AppUpdateDecision {
  const AppUpdateDecision({required this.updateRequired, required this.policy});

  final bool updateRequired;
  final VersionPolicy policy;
}
