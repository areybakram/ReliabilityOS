import 'package:api_contracts/api_contracts.dart' as api;

import '../domain/app_build_info.dart';
import '../domain/version_number.dart';
import '../domain/version_policy.dart';
import '../domain/version_policy_repository.dart';

final class ApiVersionPolicyRepository implements VersionPolicyRepository {
  const ApiVersionPolicyRepository(this._api);

  final api.AppApi _api;

  @override
  Future<VersionPolicy> fetchPolicy(AppBuildInfo buildInfo) async {
    final platform = switch (buildInfo.platform) {
      AppPlatform.android => api.Platform.android,
      AppPlatform.ios => api.Platform.ios,
      AppPlatform.other => throw UnsupportedError(
        'Unsupported mobile platform',
      ),
    };

    final response = await _api.getAppVersionPolicy(
      platform: platform,
      version: buildInfo.versionLabel,
      build: buildInfo.buildNumber,
    );
    final data = response.data;
    if (data == null) {
      throw StateError('Version policy response had no body');
    }

    final recommended = data.recommendedVersion;
    return VersionPolicy(
      minimumVersion: VersionNumber.parse(data.minimumVersion),
      minimumBuild: data.minimumBuild,
      updateUrl: _parseWebUri(data.updateUrl, 'updateUrl'),
      recommendedVersion: recommended == null
          ? null
          : VersionNumber.parse(recommended),
      webConsoleUrl: data.webConsoleUrl == null
          ? null
          : _parseWebUri(data.webConsoleUrl!, 'webConsoleUrl'),
    );
  }

  Uri _parseWebUri(String raw, String field) {
    final uri = Uri.tryParse(raw);
    if (uri == null ||
        !uri.isAbsolute ||
        (uri.scheme != 'https' && uri.scheme != 'http')) {
      throw FormatException('Version policy $field is not an HTTP(S) URL');
    }
    return uri;
  }
}
