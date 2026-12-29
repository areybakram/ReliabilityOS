import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child) {
  return MaterialApp(
    theme: ReliabilityTheme.dark(),
    home: Scaffold(
      backgroundColor: AppColors.black,
      body: Center(child: child),
    ),
  );
}

void main() {
  test('exposes the package version and design tokens', () {
    expect(designSystemVersion, '0.2.0');
    expect(AppColors.primary, const Color(0xFF5CF2A8));
    expect(AppColors.text, const Color(0xFFF1FBF5));
    expect(AppRadii.card, 24);
    expect(ReliabilityTypography.family, 'packages/design_system/Outfit');
  });

  test('theme uses the brand palette and green-only error colour', () {
    final theme = ReliabilityTheme.dark();

    expect(theme.scaffoldBackgroundColor, AppColors.black);
    expect(theme.colorScheme.primary, AppColors.primary);
    expect(theme.colorScheme.error, AppColors.primary);
    expect(
      theme.textTheme.headlineMedium?.fontFamily,
      ReliabilityTypography.family,
    );
  });

  testWidgets('severity badges show all four labels and styles', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SeverityBadge(level: SeverityLevel.sev1),
            SeverityBadge(level: SeverityLevel.sev2),
            SeverityBadge(level: SeverityLevel.sev3),
            SeverityBadge(level: SeverityLevel.sev4),
          ],
        ),
      ),
    );

    expect(find.text('SEV1'), findsOneWidget);
    expect(find.text('SEV2'), findsOneWidget);
    expect(find.text('SEV3'), findsOneWidget);
    expect(find.text('SEV4'), findsOneWidget);
  });

  testWidgets('nav bar reports selection and renders a badge', (tester) async {
    var selected = -1;
    await tester.pumpWidget(
      _app(
        FloatingNavBar(
          currentIndex: 0,
          onSelected: (index) => selected = index,
          destinations: const [
            NavDestination(label: 'Overview', icon: Icons.home_outlined),
            NavDestination(
              label: 'Incidents',
              icon: Icons.warning_amber_rounded,
              badgeCount: 3,
            ),
          ],
        ),
      ),
    );

    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Incidents'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    await tester.tap(find.text('Incidents'));
    expect(selected, 1);
  });

  testWidgets('state view exposes its action', (tester) async {
    var retried = false;
    await tester.pumpWidget(
      _app(
        StateView(
          type: StateViewType.error,
          title: 'Could not load incidents',
          message: 'The server did not respond.',
          actionLabel: 'Retry',
          onAction: () => retried = true,
        ),
      ),
    );

    expect(find.text('Could not load incidents'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(retried, isTrue);
  });
}
