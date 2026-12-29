@Tags(['golden'])
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reliabilityos_mobile/app/app.dart';
import 'package:reliabilityos_mobile/features/system/application/version_gate_controller.dart';
import 'package:reliabilityos_mobile/features/system/domain/app_build_info.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_number.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_policy.dart';
import 'package:reliabilityos_mobile/features/system/domain/version_policy_repository.dart';

final _goldenKey = GlobalKey();

class _AllowedRepository implements VersionPolicyRepository {
  @override
  Future<VersionPolicy> fetchPolicy(AppBuildInfo buildInfo) async {
    return VersionPolicy(
      minimumVersion: VersionNumber.parse('0.1.0'),
      minimumBuild: 1,
      updateUrl: Uri.parse('https://updates.example.test/android'),
      webConsoleUrl: Uri.parse('https://app.example.test'),
    );
  }
}

void main() {
  testWidgets('Stage A shell matches the approved baseline', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appBuildInfoProvider.overrideWith(
            (ref) async => const AppBuildInfo(
              versionLabel: '0.1.0',
              version: VersionNumber(major: 0, minor: 1, patch: 0),
              buildNumber: 1,
              platform: AppPlatform.android,
            ),
          ),
          versionPolicyRepositoryProvider.overrideWithValue(
            _AllowedRepository(),
          ),
        ],
        child: RepaintBoundary(
          key: _goldenKey,
          child: const ReliabilityOsApp(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byKey(_goldenKey),
      matchesGoldenFile('goldens/app_shell.png'),
    );
  });
}
