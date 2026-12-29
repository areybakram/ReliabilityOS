import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../features/system/presentation/version_gate_screen.dart';
import '../l10n/app_localizations.dart';

class ReliabilityOsApp extends StatelessWidget {
  const ReliabilityOsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ReliabilityTheme.dark();
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      themeMode: ThemeMode.dark,
      theme: theme,
      darkTheme: theme,
      debugShowCheckedModeBanner: false,
      home: const VersionGateScreen(),
    );
  }
}
