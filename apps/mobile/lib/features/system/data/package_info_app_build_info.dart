import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../domain/app_build_info.dart';
import '../domain/version_number.dart';

Future<AppBuildInfo> readAppBuildInfo() async {
  final info = await PackageInfo.fromPlatform();
  final buildNumber = int.tryParse(info.buildNumber);
  if (buildNumber == null) {
    throw StateError('The installed build number is not an integer');
  }
  final platform = switch (defaultTargetPlatform) {
    TargetPlatform.android => AppPlatform.android,
    TargetPlatform.iOS => AppPlatform.ios,
    _ => AppPlatform.other,
  };
  return AppBuildInfo(
    versionLabel: info.version,
    version: VersionNumber.parse(info.version),
    buildNumber: buildNumber,
    platform: platform,
  );
}
