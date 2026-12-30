import 'dart:io';
import 'dart:math';

import 'package:package_info_plus/package_info_plus.dart';

import '../domain/auth_environment_ports.dart';
import '../domain/auth_models.dart';
import '../domain/auth_token_store.dart';

final class PackageInfoDeviceInfoProvider implements DeviceInfoProvider {
  const PackageInfoDeviceInfoProvider(this._tokenStore);

  final AuthTokenStore _tokenStore;

  @override
  Future<DeviceInfo> currentDevice() async {
    final packageInfo = await PackageInfo.fromPlatform();
    final installationId = await _tokenStore.readOrCreateInstallationId(
      _generateUuidV4,
    );
    return DeviceInfo(
      installationId: installationId,
      platform: Platform.isIOS
          ? AuthDevicePlatform.ios
          : AuthDevicePlatform.android,
      appVersion: packageInfo.version,
      deviceName: packageInfo.appName,
      osVersion: Platform.operatingSystemVersion,
      locale: Platform.localeName,
    );
  }

  String _generateUuidV4() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-'
        '${hex.substring(20, 32)}';
  }
}
