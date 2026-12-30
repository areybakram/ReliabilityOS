import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// Application title used before the final product name is selected.
  ///
  /// In en, this message translates to:
  /// **'ReliabilityOS'**
  String get appTitle;

  /// Title shown while the app checks its version policy.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates'**
  String get checkingForUpdatesTitle;

  /// Body shown while the app checks its version policy.
  ///
  /// In en, this message translates to:
  /// **'Confirming this version can talk to the server.'**
  String get checkingForUpdatesBody;

  /// Title shown when the version check cannot reach or read the server.
  ///
  /// In en, this message translates to:
  /// **'Could not check for updates'**
  String get versionCheckFailedTitle;

  /// Body shown when the version check fails.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get versionCheckFailedBody;

  /// Button label to retry a failed request.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Title shown when this app version is below the server minimum.
  ///
  /// In en, this message translates to:
  /// **'Update the app'**
  String get updateRequiredTitle;

  /// Body shown when an app update is required.
  ///
  /// In en, this message translates to:
  /// **'This version can no longer talk to the server. Update to continue.'**
  String get updateRequiredBody;

  /// Button label opening the app update destination.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateNow;

  /// Secondary button label on the forced-update screen.
  ///
  /// In en, this message translates to:
  /// **'Open the web console'**
  String get openWebConsole;

  /// Message shown when an external update or web-console link cannot be opened.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link.'**
  String get couldNotOpenLink;

  /// Honest title used for shell tabs whose feature has not been built.
  ///
  /// In en, this message translates to:
  /// **'Not built yet'**
  String get screenNotBuiltTitle;

  /// Body text for a placeholder tab in the Stage A shell.
  ///
  /// In en, this message translates to:
  /// **'The {screen} screen will be connected in later slices.'**
  String screenComingSoon(String screen);

  /// Bottom navigation label for Overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get navOverview;

  /// Bottom navigation label for Incidents.
  ///
  /// In en, this message translates to:
  /// **'Incidents'**
  String get navIncidents;

  /// Bottom navigation label for On-call.
  ///
  /// In en, this message translates to:
  /// **'On-call'**
  String get navOncall;

  /// Bottom navigation label for Services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get navServices;

  /// Bottom navigation label for Profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @authTagline.
  ///
  /// In en, this message translates to:
  /// **'Sign in to receive your pages.'**
  String get authTagline;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInButton;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordLink;

  /// No description provided for @invitationHint.
  ///
  /// In en, this message translates to:
  /// **'Have an invitation? Open the link in your email.'**
  String get invitationHint;

  /// No description provided for @restoringSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Restoring your session'**
  String get restoringSessionTitle;

  /// No description provided for @restoringSessionBody.
  ///
  /// In en, this message translates to:
  /// **'Checking your saved sign-in.'**
  String get restoringSessionBody;

  /// No description provided for @restoreSessionFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not restore your session'**
  String get restoreSessionFailedTitle;

  /// No description provided for @restoreSessionFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get restoreSessionFailedBody;

  /// No description provided for @sessionExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in again'**
  String get sessionExpiredTitle;

  /// No description provided for @sessionExpiredBody.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Sign in to continue.'**
  String get sessionExpiredBody;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get fieldRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 12 characters.'**
  String get passwordTooShort;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordMismatch;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in {seconds} seconds.'**
  String errorRateLimited(int seconds);

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get errorNetwork;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The request timed out. Try again.'**
  String get errorTimeout;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get errorUnexpected;

  /// No description provided for @errorValidation.
  ///
  /// In en, this message translates to:
  /// **'Check the details and try again.'**
  String get errorValidation;

  /// No description provided for @errorInvitationExpired.
  ///
  /// In en, this message translates to:
  /// **'This invitation is no longer valid.'**
  String get errorInvitationExpired;

  /// No description provided for @errorInvitationNotFound.
  ///
  /// In en, this message translates to:
  /// **'This invitation could not be found.'**
  String get errorInvitationNotFound;

  /// No description provided for @errorAlreadyMember.
  ///
  /// In en, this message translates to:
  /// **'That account already belongs to this organisation.'**
  String get errorAlreadyMember;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to do that.'**
  String get errorForbidden;

  /// No description provided for @errorSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Sign in again.'**
  String get errorSessionExpired;

  /// No description provided for @errorAccessRemoved.
  ///
  /// In en, this message translates to:
  /// **'Your access changed. Switch organisation or sign in again.'**
  String get errorAccessRemoved;

  /// No description provided for @errorInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'That code did not work. Try again.'**
  String get errorInvalidCode;

  /// No description provided for @errorInvalidRecoveryCode.
  ///
  /// In en, this message translates to:
  /// **'That recovery code did not work. Try again.'**
  String get errorInvalidRecoveryCode;

  /// No description provided for @errorInvalidResetToken.
  ///
  /// In en, this message translates to:
  /// **'This reset link is invalid or has expired.'**
  String get errorInvalidResetToken;

  /// No description provided for @errorMfaNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Two-step sign-in is not enabled for this account.'**
  String get errorMfaNotEnabled;

  /// No description provided for @errorInvalidChallenge.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to continue.'**
  String get errorInvalidChallenge;

  /// No description provided for @mfaTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your code'**
  String get mfaTitle;

  /// No description provided for @mfaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From your authenticator app'**
  String get mfaSubtitle;

  /// No description provided for @mfaCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get mfaCodeLabel;

  /// No description provided for @mfaCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code.'**
  String get mfaCodeInvalid;

  /// No description provided for @mfaVerifyButton.
  ///
  /// In en, this message translates to:
  /// **'Verify and continue'**
  String get mfaVerifyButton;

  /// No description provided for @mfaUseRecovery.
  ///
  /// In en, this message translates to:
  /// **'Use a recovery code'**
  String get mfaUseRecovery;

  /// No description provided for @mfaUseAuthenticator.
  ///
  /// In en, this message translates to:
  /// **'Use authenticator code'**
  String get mfaUseAuthenticator;

  /// No description provided for @mfaRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Use a recovery code'**
  String get mfaRecoveryTitle;

  /// No description provided for @mfaRecoverySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter one of your saved recovery codes.'**
  String get mfaRecoverySubtitle;

  /// No description provided for @recoveryCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Recovery code'**
  String get recoveryCodeLabel;

  /// No description provided for @mfaVerifyRecoveryButton.
  ///
  /// In en, this message translates to:
  /// **'Verify recovery code'**
  String get mfaVerifyRecoveryButton;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We email a link that works once.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @resetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'If that address has an account, a link is on its way.'**
  String get resetLinkSent;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use at least 12 characters.'**
  String get resetPasswordSubtitle;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @setPasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Set new password'**
  String get setPasswordButton;

  /// No description provided for @resetPasswordSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get resetPasswordSuccessTitle;

  /// No description provided for @resetPasswordSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your new password.'**
  String get resetPasswordSuccessBody;

  /// No description provided for @goToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Go to sign in'**
  String get goToSignIn;

  /// No description provided for @missingResetTokenTitle.
  ///
  /// In en, this message translates to:
  /// **'This reset link is incomplete'**
  String get missingResetTokenTitle;

  /// No description provided for @missingResetTokenBody.
  ///
  /// In en, this message translates to:
  /// **'Open the link from your email again.'**
  String get missingResetTokenBody;

  /// No description provided for @invitationLoadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Loading invitation'**
  String get invitationLoadingTitle;

  /// No description provided for @invitationLoadingBody.
  ///
  /// In en, this message translates to:
  /// **'Checking the invitation details.'**
  String get invitationLoadingBody;

  /// No description provided for @invitationExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Invitation unavailable'**
  String get invitationExpiredTitle;

  /// No description provided for @invitationExpiredBody.
  ///
  /// In en, this message translates to:
  /// **'This invitation is no longer valid. Ask an admin for a new one.'**
  String get invitationExpiredBody;

  /// No description provided for @invitationLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load this invitation'**
  String get invitationLoadFailedTitle;

  /// No description provided for @acceptInvitationJoin.
  ///
  /// In en, this message translates to:
  /// **'Join {org}'**
  String acceptInvitationJoin(String org);

  /// No description provided for @acceptInvitationInvited.
  ///
  /// In en, this message translates to:
  /// **'{inviter} invited you as {role}'**
  String acceptInvitationInvited(String inviter, String role);

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @createPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Create password'**
  String get createPasswordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Use at least 12 characters.'**
  String get passwordHint;

  /// No description provided for @passwordStrengthWeak.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get passwordStrengthWeak;

  /// No description provided for @passwordStrengthMedium.
  ///
  /// In en, this message translates to:
  /// **'Getting stronger'**
  String get passwordStrengthMedium;

  /// No description provided for @passwordStrengthStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong password'**
  String get passwordStrengthStrong;

  /// No description provided for @roleCapabilityTitle.
  ///
  /// In en, this message translates to:
  /// **'As a {role} you can'**
  String roleCapabilityTitle(String role);

  /// No description provided for @roleCapabilityOwner.
  ///
  /// In en, this message translates to:
  /// **'Manage everything in the organisation, including members, billing and ownership.'**
  String get roleCapabilityOwner;

  /// No description provided for @roleCapabilityAdmin.
  ///
  /// In en, this message translates to:
  /// **'Manage members, services, integrations, schedules and policies.'**
  String get roleCapabilityAdmin;

  /// No description provided for @roleCapabilityResponder.
  ///
  /// In en, this message translates to:
  /// **'View, acknowledge, update and resolve incidents, and manage your own notification settings.'**
  String get roleCapabilityResponder;

  /// No description provided for @roleCapabilityObserver.
  ///
  /// In en, this message translates to:
  /// **'Read incidents and reports. Operational actions are not available.'**
  String get roleCapabilityObserver;

  /// No description provided for @acceptInvitationButton.
  ///
  /// In en, this message translates to:
  /// **'Accept and continue'**
  String get acceptInvitationButton;

  /// No description provided for @roleOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get roleOwner;

  /// No description provided for @roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleAdmin;

  /// No description provided for @roleResponder.
  ///
  /// In en, this message translates to:
  /// **'Responder'**
  String get roleResponder;

  /// No description provided for @roleObserver.
  ///
  /// In en, this message translates to:
  /// **'Observer'**
  String get roleObserver;

  /// No description provided for @organisationSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Organisations'**
  String get organisationSwitchTitle;

  /// No description provided for @organisationSwitchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Switching clears cached data on this phone'**
  String get organisationSwitchSubtitle;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @switchOrganisation.
  ///
  /// In en, this message translates to:
  /// **'Switch organisation'**
  String get switchOrganisation;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @accessRemovedTitle.
  ///
  /// In en, this message translates to:
  /// **'You cannot open this'**
  String get accessRemovedTitle;

  /// No description provided for @accessRemovedBody.
  ///
  /// In en, this message translates to:
  /// **'Your access changed, or this link is no longer valid. Nothing about the incident is shown.'**
  String get accessRemovedBody;

  /// No description provided for @accessRemovedSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Sign in again'**
  String get accessRemovedSignInAgain;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
