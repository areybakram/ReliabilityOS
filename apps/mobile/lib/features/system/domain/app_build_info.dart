import 'version_number.dart';

enum AppPlatform { android, ios, other }

final class AppBuildInfo {
  const AppBuildInfo({
    required this.versionLabel,
    required this.version,
    required this.buildNumber,
    required this.platform,
  });

  final String versionLabel;
  final VersionNumber version;
  final int buildNumber;
  final AppPlatform platform;
}
