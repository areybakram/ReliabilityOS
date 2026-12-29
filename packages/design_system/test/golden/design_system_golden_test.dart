@Tags(['golden'])
library;

import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final _goldenKey = GlobalKey();

void main() {
  testWidgets('design system gallery matches the approved baseline', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: ReliabilityTheme.dark(),
        debugShowCheckedModeBanner: false,
        home: RepaintBoundary(
          key: _goldenKey,
          child: GlowBackground(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xxl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BrandMark(),
                    const SizedBox(height: AppSpacing.xl),
                    Text(
                      'ReliabilityOS',
                      style: ReliabilityTheme.dark().textTheme.headlineLarge,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Sign in to receive your pages.',
                      style: ReliabilityTheme.dark().textTheme.bodyMedium
                          ?.copyWith(color: AppColors.textMuted),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    const Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        SeverityBadge(level: SeverityLevel.sev1),
                        SeverityBadge(level: SeverityLevel.sev2),
                        SeverityBadge(level: SeverityLevel.sev3),
                        SeverityBadge(level: SeverityLevel.sev4),
                      ],
                    ),
                    const Spacer(),
                    GlassSurface(
                      padding: const EdgeInsets.all(AppSpacing.xxl),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Checkout payments failing',
                            style: ReliabilityTheme.dark().textTheme.titleLarge,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            'Kiryana Mart, payments-api, production',
                            style: ReliabilityTypography.caption,
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          ReliabilityPrimaryButton(
                            label: 'Acknowledge',
                            icon: Icons.check_rounded,
                            onPressed: () {},
                          ),
                          const SizedBox(height: AppSpacing.md),
                          ReliabilitySecondaryButton(
                            label: 'Assign to someone else',
                            icon: Icons.swap_horiz_rounded,
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    FloatingNavBar(
                      currentIndex: 0,
                      onSelected: (_) {},
                      destinations: const [
                        NavDestination(
                          label: 'Overview',
                          icon: Icons.home_outlined,
                          selectedIcon: Icons.home_rounded,
                        ),
                        NavDestination(
                          label: 'Incidents',
                          icon: Icons.warning_amber_rounded,
                          badgeCount: 3,
                        ),
                        NavDestination(
                          label: 'On-call',
                          icon: Icons.schedule_rounded,
                        ),
                        NavDestination(
                          label: 'Services',
                          icon: Icons.dns_outlined,
                        ),
                        NavDestination(
                          label: 'Profile',
                          icon: Icons.person_outline_rounded,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byKey(_goldenKey),
      matchesGoldenFile('goldens/design_system_gallery.png'),
    );
  });
}
