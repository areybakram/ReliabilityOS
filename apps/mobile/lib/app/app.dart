import 'package:material_ui/material_ui.dart';

import '../core/config/app_config.dart';
import '../l10n/app_localizations.dart';

/// Root widget for the ReliabilityOS mobile app.
///
/// Phase 0 intentionally renders a localization-backed placeholder. Phase 1
/// replaces this shell with the design system and five-tab navigation.
class ReliabilityOsApp extends StatelessWidget {
  const ReliabilityOsApp({required this.config, super.key});

  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: _BootstrapHome(environmentLabel: config.environment.label),
    );
  }
}

class _BootstrapHome extends StatelessWidget {
  const _BootstrapHome({required this.environmentLabel});

  final String environmentLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.appTitle,
                  style: textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.foundationReadyTitle,
                  style: textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.foundationReadyBody,
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.environmentLabel(environmentLabel),
                  style: textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
