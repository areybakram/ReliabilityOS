@Tags(['golden'])
library;

import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reliabilityos_mobile/app/shell/app_shell.dart';
import 'package:reliabilityos_mobile/l10n/app_localizations.dart';

final _goldenKey = GlobalKey();

void main() {
  testWidgets('Stage A shell matches the approved baseline', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final theme = ReliabilityTheme.dark();
    await tester.pumpWidget(
      RepaintBoundary(
        key: _goldenKey,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          themeMode: ThemeMode.dark,
          theme: theme,
          darkTheme: theme,
          debugShowCheckedModeBanner: false,
          home: const AppShell(),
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
