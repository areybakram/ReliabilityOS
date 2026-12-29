import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/features/system/application/check_app_version.dart';
import 'package:reliabilityos_mobile/features/system/domain/app_build_info.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_number.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_policy.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_policy_repository.dart';

class _FakeRepository implements VersionPolicyRepository {
  _FakeRepository(this.policy);

  final VersionPolicy policy;
  AppBuildInfo? requestedBuild;

  @override
  Future<VersionPolicy> fetchPolicy(AppBuildInfo buildInfo) async {
    requestedBuild = buildInfo;
    return policy;
  }
}

VersionPolicy _policy({
  String minimumVersion = '1.5.0',
  int minimumBuild = 10,
  String? recommendedVersion,
}) {
  return VersionPolicy(
    minimumVersion: VersionNumber.parse(minimumVersion),
    minimumBuild: minimumBuild,
    updateUrl: Uri.parse('https://updates.example.test'),
    recommendedVersion: recommendedVersion == null
        ? null
        : VersionNumber.parse(recommendedVersion),
  );
}

AppBuildInfo _build(String version, int buildNumber) {
  return AppBuildInfo(
    versionLabel: version,
    version: VersionNumber.parse(version),
    buildNumber: buildNumber,
    platform: AppPlatform.android,
  );
}

void main() {
  group('CheckAppVersion', () {
    test('requires an update below the minimum version', () async {
      final repository = _FakeRepository(_policy());
      final decision = await CheckAppVersion(repository)(_build('1.4.9', 100));

      expect(decision.updateRequired, isTrue);
      expect(repository.requestedBuild?.versionLabel, '1.4.9');
    });

    test(
      'requires an update below the minimum build at the same version',
      () async {
        final decision = await CheckAppVersion(_FakeRepository(_policy()))(
          _build('1.5.0', 9),
        );

        expect(decision.updateRequired, isTrue);
      },
    );

    test('allows the exact minimum version and build', () async {
      final decision = await CheckAppVersion(_FakeRepository(_policy()))(
        _build('1.5.0', 10),
      );

      expect(decision.updateRequired, isFalse);
    });

    test('allows a newer version regardless of build number', () async {
      final decision = await CheckAppVersion(_FakeRepository(_policy()))(
        _build('1.6.0', 1),
      );

      expect(decision.updateRequired, isFalse);
    });

    test('does not force an update for a recommended-only version', () async {
      final decision = await CheckAppVersion(
        _FakeRepository(_policy(recommendedVersion: '9.0.0')),
      )(_build('1.5.0', 10));

      expect(decision.updateRequired, isFalse);
    });
  });
}
