import 'version_number.dart';

final class VersionPolicy {
  const VersionPolicy({
    required this.minimumVersion,
    required this.minimumBuild,
    required this.updateUrl,
    this.recommendedVersion,
    this.webConsoleUrl,
  });

  final VersionNumber minimumVersion;
  final int minimumBuild;
  final Uri updateUrl;
  final VersionNumber? recommendedVersion;
  final Uri? webConsoleUrl;
}
