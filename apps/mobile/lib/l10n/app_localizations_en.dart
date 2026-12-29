// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ReliabilityOS';

  @override
  String get foundationReadyTitle => 'Foundation ready';

  @override
  String get foundationReadyBody =>
      'This build contains no product features yet.';

  @override
  String environmentLabel(String environment) {
    return 'Environment: $environment';
  }
}
