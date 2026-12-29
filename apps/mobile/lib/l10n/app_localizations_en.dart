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
  String get checkingForUpdatesTitle => 'Checking for updates';

  @override
  String get checkingForUpdatesBody =>
      'Confirming this version can talk to the server.';

  @override
  String get versionCheckFailedTitle => 'Could not check for updates';

  @override
  String get versionCheckFailedBody => 'Check your connection and try again.';

  @override
  String get retry => 'Retry';

  @override
  String get updateRequiredTitle => 'Update the app';

  @override
  String get updateRequiredBody =>
      'This version can no longer talk to the server. Update to continue.';

  @override
  String get updateNow => 'Update now';

  @override
  String get openWebConsole => 'Open the web console';

  @override
  String get couldNotOpenLink => 'Could not open the link.';

  @override
  String get screenNotBuiltTitle => 'Not built yet';

  @override
  String screenComingSoon(String screen) {
    return 'The $screen screen will be connected in later slices.';
  }

  @override
  String get navOverview => 'Overview';

  @override
  String get navIncidents => 'Incidents';

  @override
  String get navOncall => 'On-call';

  @override
  String get navServices => 'Services';

  @override
  String get navProfile => 'Profile';
}
