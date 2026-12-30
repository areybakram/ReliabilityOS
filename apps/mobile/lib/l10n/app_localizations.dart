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

  /// No description provided for @errorPendingAcknowledgement.
  ///
  /// In en, this message translates to:
  /// **'Finish sending your pending acknowledgement before switching organisation or signing out.'**
  String get errorPendingAcknowledgement;

  /// No description provided for @errorVersionConflict.
  ///
  /// In en, this message translates to:
  /// **'Someone else changed this incident. The latest version is shown.'**
  String get errorVersionConflict;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'That item could not be found.'**
  String get errorNotFound;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @loadingLabel.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loadingLabel;

  /// No description provided for @loadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load this'**
  String get loadErrorTitle;

  /// No description provided for @loadErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get loadErrorBody;

  /// No description provided for @offlineTitle.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get offlineTitle;

  /// No description provided for @offlineBody.
  ///
  /// In en, this message translates to:
  /// **'Showing saved data if available. Check your connection and try again.'**
  String get offlineBody;

  /// No description provided for @forbiddenTitle.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission'**
  String get forbiddenTitle;

  /// No description provided for @forbiddenBody.
  ///
  /// In en, this message translates to:
  /// **'Your role does not include access to this screen.'**
  String get forbiddenBody;

  /// No description provided for @notFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get notFoundTitle;

  /// No description provided for @notFoundBody.
  ///
  /// In en, this message translates to:
  /// **'It may have been removed or you may not have access.'**
  String get notFoundBody;

  /// No description provided for @updatedJustNow.
  ///
  /// In en, this message translates to:
  /// **'Updated just now'**
  String get updatedJustNow;

  /// No description provided for @updatedMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'Updated {minutes} min ago'**
  String updatedMinutesAgo(int minutes);

  /// No description provided for @updatedHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'Updated {hours} h ago'**
  String updatedHoursAgo(int hours);

  /// No description provided for @cachedJustNow.
  ///
  /// In en, this message translates to:
  /// **'Saved just now'**
  String get cachedJustNow;

  /// No description provided for @cachedAge.
  ///
  /// In en, this message translates to:
  /// **'Saved {age}'**
  String cachedAge(String age);

  /// No description provided for @statusTriggered.
  ///
  /// In en, this message translates to:
  /// **'Triggered'**
  String get statusTriggered;

  /// No description provided for @statusInvestigating.
  ///
  /// In en, this message translates to:
  /// **'Investigating'**
  String get statusInvestigating;

  /// No description provided for @statusMonitoring.
  ///
  /// In en, this message translates to:
  /// **'Monitoring'**
  String get statusMonitoring;

  /// No description provided for @statusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get statusResolved;

  /// No description provided for @criticalityCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get criticalityCritical;

  /// No description provided for @criticalityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get criticalityHigh;

  /// No description provided for @criticalityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get criticalityMedium;

  /// No description provided for @criticalityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get criticalityLow;

  /// No description provided for @responderRoleCommander.
  ///
  /// In en, this message translates to:
  /// **'Commander'**
  String get responderRoleCommander;

  /// No description provided for @responderRoleResponder.
  ///
  /// In en, this message translates to:
  /// **'Responder'**
  String get responderRoleResponder;

  /// No description provided for @responderRoleCommunicator.
  ///
  /// In en, this message translates to:
  /// **'Communicator'**
  String get responderRoleCommunicator;

  /// No description provided for @alertStatusFiring.
  ///
  /// In en, this message translates to:
  /// **'Firing'**
  String get alertStatusFiring;

  /// No description provided for @alertStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get alertStatusResolved;

  /// No description provided for @servicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get servicesTitle;

  /// No description provided for @servicesSummary.
  ///
  /// In en, this message translates to:
  /// **'{services} services, {clients} clients'**
  String servicesSummary(int services, int clients);

  /// No description provided for @servicesNoOpenIncident.
  ///
  /// In en, this message translates to:
  /// **'No open incident'**
  String get servicesNoOpenIncident;

  /// No description provided for @servicesSev1Open.
  ///
  /// In en, this message translates to:
  /// **'SEV1 open'**
  String get servicesSev1Open;

  /// No description provided for @servicesSev2Open.
  ///
  /// In en, this message translates to:
  /// **'SEV2 open'**
  String get servicesSev2Open;

  /// No description provided for @servicesSev3Open.
  ///
  /// In en, this message translates to:
  /// **'SEV3 open'**
  String get servicesSev3Open;

  /// No description provided for @servicesSev4Open.
  ///
  /// In en, this message translates to:
  /// **'SEV4 open'**
  String get servicesSev4Open;

  /// No description provided for @servicesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search services'**
  String get servicesSearchHint;

  /// No description provided for @servicesFilterAllClients.
  ///
  /// In en, this message translates to:
  /// **'All clients'**
  String get servicesFilterAllClients;

  /// No description provided for @servicesFilterCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get servicesFilterCritical;

  /// No description provided for @servicesFilterOpenIncident.
  ///
  /// In en, this message translates to:
  /// **'Open incident'**
  String get servicesFilterOpenIncident;

  /// No description provided for @servicesFilterArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get servicesFilterArchived;

  /// No description provided for @servicesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No services yet'**
  String get servicesEmptyTitle;

  /// No description provided for @servicesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Services appear here once they are added to the catalog.'**
  String get servicesEmptyBody;

  /// No description provided for @servicesNoMatchesTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching services'**
  String get servicesNoMatchesTitle;

  /// No description provided for @servicesNoMatchesBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or filter.'**
  String get servicesNoMatchesBody;

  /// No description provided for @serviceClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get serviceClearFilters;

  /// No description provided for @serviceNoClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get serviceNoClient;

  /// No description provided for @servicesNoClients.
  ///
  /// In en, this message translates to:
  /// **'No clients available.'**
  String get servicesNoClients;

  /// No description provided for @serviceDependenciesTitle.
  ///
  /// In en, this message translates to:
  /// **'Dependencies'**
  String get serviceDependenciesTitle;

  /// No description provided for @serviceDependenciesInfo.
  ///
  /// In en, this message translates to:
  /// **'Information only'**
  String get serviceDependenciesInfo;

  /// No description provided for @serviceDependsOn.
  ///
  /// In en, this message translates to:
  /// **'Depends on'**
  String get serviceDependsOn;

  /// No description provided for @serviceDependedBy.
  ///
  /// In en, this message translates to:
  /// **'Used by'**
  String get serviceDependedBy;

  /// No description provided for @serviceNoDependencies.
  ///
  /// In en, this message translates to:
  /// **'No dependencies recorded.'**
  String get serviceNoDependencies;

  /// No description provided for @serviceDescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get serviceDescriptionTitle;

  /// No description provided for @serviceOwnerLabel.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get serviceOwnerLabel;

  /// No description provided for @serviceNoOwner.
  ///
  /// In en, this message translates to:
  /// **'No owner team recorded.'**
  String get serviceNoOwner;

  /// No description provided for @serviceLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get serviceLinksTitle;

  /// No description provided for @serviceLinkRepository.
  ///
  /// In en, this message translates to:
  /// **'Repository'**
  String get serviceLinkRepository;

  /// No description provided for @serviceLinkDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get serviceLinkDashboard;

  /// No description provided for @serviceLinkRunbook.
  ///
  /// In en, this message translates to:
  /// **'Runbook'**
  String get serviceLinkRunbook;

  /// No description provided for @serviceNoLinks.
  ///
  /// In en, this message translates to:
  /// **'No links recorded.'**
  String get serviceNoLinks;

  /// No description provided for @serviceEscalationTitle.
  ///
  /// In en, this message translates to:
  /// **'Escalation'**
  String get serviceEscalationTitle;

  /// No description provided for @serviceNoEscalationPolicy.
  ///
  /// In en, this message translates to:
  /// **'No escalation policy is available yet. Escalation policies arrive in a later stage.'**
  String get serviceNoEscalationPolicy;

  /// No description provided for @serviceOpenIncidentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Open incidents'**
  String get serviceOpenIncidentsTitle;

  /// No description provided for @serviceNoOpenIncidents.
  ///
  /// In en, this message translates to:
  /// **'No open incidents.'**
  String get serviceNoOpenIncidents;

  /// No description provided for @serviceProjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get serviceProjectLabel;

  /// No description provided for @serviceCriticalityLabel.
  ///
  /// In en, this message translates to:
  /// **'Criticality'**
  String get serviceCriticalityLabel;

  /// No description provided for @clientSummary.
  ///
  /// In en, this message translates to:
  /// **'{projects} projects, {services} services'**
  String clientSummary(int projects, int services);

  /// No description provided for @clientTargetsMetTitle.
  ///
  /// In en, this message translates to:
  /// **'Targets met'**
  String get clientTargetsMetTitle;

  /// No description provided for @clientTargetsMetDetail.
  ///
  /// In en, this message translates to:
  /// **'{met} of {total} incidents met targets this month'**
  String clientTargetsMetDetail(int met, int total);

  /// No description provided for @clientTargetsMetEmpty.
  ///
  /// In en, this message translates to:
  /// **'No incidents this month yet.'**
  String get clientTargetsMetEmpty;

  /// No description provided for @clientTargetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Targets'**
  String get clientTargetsTitle;

  /// No description provided for @clientTargetsUnit.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get clientTargetsUnit;

  /// No description provided for @clientTargetColumn.
  ///
  /// In en, this message translates to:
  /// **'Ack'**
  String get clientTargetColumn;

  /// No description provided for @clientResolveColumn.
  ///
  /// In en, this message translates to:
  /// **'Resolve'**
  String get clientResolveColumn;

  /// No description provided for @clientSeverityColumn.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get clientSeverityColumn;

  /// No description provided for @clientIncidentsByMonth.
  ///
  /// In en, this message translates to:
  /// **'Incidents by month'**
  String get clientIncidentsByMonth;

  /// No description provided for @clientNoIncidentsByMonth.
  ///
  /// In en, this message translates to:
  /// **'No incident history yet.'**
  String get clientNoIncidentsByMonth;

  /// No description provided for @clientReportUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Client reports'**
  String get clientReportUnavailableTitle;

  /// No description provided for @clientReportUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Reports are not available yet. They arrive in a later stage.'**
  String get clientReportUnavailableBody;

  /// No description provided for @clientChartSummary.
  ///
  /// In en, this message translates to:
  /// **'{month}: {count} incidents'**
  String clientChartSummary(String month, int count);

  /// No description provided for @incidentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Incidents'**
  String get incidentsTitle;

  /// No description provided for @incidentsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search title, number or service'**
  String get incidentsSearchHint;

  /// No description provided for @incidentsTabActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get incidentsTabActive;

  /// No description provided for @incidentsTabResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get incidentsTabResolved;

  /// No description provided for @incidentsFilterSeverity.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get incidentsFilterSeverity;

  /// No description provided for @incidentsFilterService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get incidentsFilterService;

  /// No description provided for @incidentsFilterClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get incidentsFilterClient;

  /// No description provided for @incidentsFilterStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get incidentsFilterStatus;

  /// No description provided for @incidentsFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter incidents'**
  String get incidentsFilterTitle;

  /// No description provided for @incidentsFiltersApplied.
  ///
  /// In en, this message translates to:
  /// **'{count} filters applied'**
  String incidentsFiltersApplied(int count);

  /// No description provided for @incidentsFilterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get incidentsFilterClear;

  /// No description provided for @incidentsFilterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get incidentsFilterApply;

  /// No description provided for @incidentsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get incidentsFilterAll;

  /// No description provided for @incidentsEmptyActiveTitle.
  ///
  /// In en, this message translates to:
  /// **'No active incidents'**
  String get incidentsEmptyActiveTitle;

  /// No description provided for @incidentsEmptyActiveBody.
  ///
  /// In en, this message translates to:
  /// **'Everything is quiet right now.'**
  String get incidentsEmptyActiveBody;

  /// No description provided for @incidentsEmptyResolvedTitle.
  ///
  /// In en, this message translates to:
  /// **'No resolved incidents'**
  String get incidentsEmptyResolvedTitle;

  /// No description provided for @incidentsEmptyResolvedBody.
  ///
  /// In en, this message translates to:
  /// **'Resolved incidents show up here.'**
  String get incidentsEmptyResolvedBody;

  /// No description provided for @incidentsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No incidents yet'**
  String get incidentsEmptyTitle;

  /// No description provided for @incidentsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Incidents appear here once they are created or triggered by an alert.'**
  String get incidentsEmptyBody;

  /// No description provided for @incidentNumber.
  ///
  /// In en, this message translates to:
  /// **'#{number}'**
  String incidentNumber(int number);

  /// No description provided for @incidentToAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'to acknowledge'**
  String get incidentToAcknowledge;

  /// No description provided for @incidentToResolve.
  ///
  /// In en, this message translates to:
  /// **'to resolve'**
  String get incidentToResolve;

  /// No description provided for @incidentTargetMet.
  ///
  /// In en, this message translates to:
  /// **'Target met'**
  String get incidentTargetMet;

  /// No description provided for @incidentTargetMissed.
  ///
  /// In en, this message translates to:
  /// **'Target missed'**
  String get incidentTargetMissed;

  /// No description provided for @incidentTargetPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get incidentTargetPending;

  /// No description provided for @declareTitle.
  ///
  /// In en, this message translates to:
  /// **'Declare incident'**
  String get declareTitle;

  /// No description provided for @declareSubtitle.
  ///
  /// In en, this message translates to:
  /// **'For problems no monitor caught'**
  String get declareSubtitle;

  /// No description provided for @declareTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get declareTitleLabel;

  /// No description provided for @declareServiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get declareServiceLabel;

  /// No description provided for @declareSeverityLabel.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get declareSeverityLabel;

  /// No description provided for @declareDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'What is happening'**
  String get declareDescriptionLabel;

  /// No description provided for @declareSubmit.
  ///
  /// In en, this message translates to:
  /// **'Create incident'**
  String get declareSubmit;

  /// No description provided for @declareCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating...'**
  String get declareCreating;

  /// No description provided for @declareNoPagingNote.
  ///
  /// In en, this message translates to:
  /// **'Paging is not available yet. This incident is created without paging anyone.'**
  String get declareNoPagingNote;

  /// No description provided for @declareTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a title.'**
  String get declareTitleRequired;

  /// No description provided for @declareServiceRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a service.'**
  String get declareServiceRequired;

  /// No description provided for @declareDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Describe what is happening.'**
  String get declareDescriptionRequired;

  /// No description provided for @declareServicePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Choose a service'**
  String get declareServicePlaceholder;

  /// No description provided for @declareServicePickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a service'**
  String get declareServicePickerTitle;

  /// No description provided for @declareServiceEmpty.
  ///
  /// In en, this message translates to:
  /// **'No services are available.'**
  String get declareServiceEmpty;

  /// No description provided for @declareLink.
  ///
  /// In en, this message translates to:
  /// **'Declare incident'**
  String get declareLink;

  /// No description provided for @incidentAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'Acknowledge'**
  String get incidentAcknowledge;

  /// No description provided for @incidentConfirmingAck.
  ///
  /// In en, this message translates to:
  /// **'Confirming...'**
  String get incidentConfirmingAck;

  /// No description provided for @incidentConfirmingAckBody.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the server. Not acknowledged yet.'**
  String get incidentConfirmingAckBody;

  /// No description provided for @incidentAcknowledgedBy.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged by {name}'**
  String incidentAcknowledgedBy(String name);

  /// No description provided for @incidentObserverViewOnly.
  ///
  /// In en, this message translates to:
  /// **'You have view-only access. Operational actions are not available.'**
  String get incidentObserverViewOnly;

  /// No description provided for @incidentPendingAckTitle.
  ///
  /// In en, this message translates to:
  /// **'Acknowledgement queued offline'**
  String get incidentPendingAckTitle;

  /// No description provided for @incidentPendingAckBody.
  ///
  /// In en, this message translates to:
  /// **'It has not been sent. Retry when you are connected.'**
  String get incidentPendingAckBody;

  /// No description provided for @incidentPendingAckRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry acknowledgement'**
  String get incidentPendingAckRetry;

  /// No description provided for @incidentLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load this incident'**
  String get incidentLoadErrorTitle;

  /// No description provided for @incidentVersionConflictTitle.
  ///
  /// In en, this message translates to:
  /// **'Incident changed'**
  String get incidentVersionConflictTitle;

  /// No description provided for @incidentVersionConflictBody.
  ///
  /// In en, this message translates to:
  /// **'Someone else updated this incident. The latest version is shown.'**
  String get incidentVersionConflictBody;

  /// No description provided for @incidentTabTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get incidentTabTimeline;

  /// No description provided for @incidentTabResponders.
  ///
  /// In en, this message translates to:
  /// **'Responders'**
  String get incidentTabResponders;

  /// No description provided for @incidentTabAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get incidentTabAlerts;

  /// No description provided for @incidentAlertsTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Alerts {count}'**
  String incidentAlertsTabLabel(int count);

  /// No description provided for @incidentLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get incidentLoadMore;

  /// No description provided for @incidentDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get incidentDescriptionLabel;

  /// No description provided for @timelineEmpty.
  ///
  /// In en, this message translates to:
  /// **'No timeline events yet.'**
  String get timelineEmpty;

  /// No description provided for @timelineActorSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get timelineActorSystem;

  /// No description provided for @timelineActorProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get timelineActorProvider;

  /// No description provided for @timelineCreated.
  ///
  /// In en, this message translates to:
  /// **'Incident created'**
  String get timelineCreated;

  /// No description provided for @timelineAlertAdded.
  ///
  /// In en, this message translates to:
  /// **'Alert linked'**
  String get timelineAlertAdded;

  /// No description provided for @timelineAcknowledged.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged'**
  String get timelineAcknowledged;

  /// No description provided for @timelineAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned to {name}'**
  String timelineAssigned(String name);

  /// No description provided for @timelineSeverityChanged.
  ///
  /// In en, this message translates to:
  /// **'Severity changed from {from} to {to}'**
  String timelineSeverityChanged(String from, String to);

  /// No description provided for @timelineStateChanged.
  ///
  /// In en, this message translates to:
  /// **'State changed to {status}'**
  String timelineStateChanged(String status);

  /// No description provided for @timelineNote.
  ///
  /// In en, this message translates to:
  /// **'Note added'**
  String get timelineNote;

  /// No description provided for @timelineResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get timelineResolved;

  /// No description provided for @timelineReopened.
  ///
  /// In en, this message translates to:
  /// **'Reopened'**
  String get timelineReopened;

  /// No description provided for @timelineMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged duplicate'**
  String get timelineMerged;

  /// No description provided for @timelineByActor.
  ///
  /// In en, this message translates to:
  /// **'{actor}'**
  String timelineByActor(String actor);

  /// No description provided for @respondersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No responders yet.'**
  String get respondersEmpty;

  /// No description provided for @respondersAddOrChange.
  ///
  /// In en, this message translates to:
  /// **'Add responder or change role'**
  String get respondersAddOrChange;

  /// No description provided for @respondersYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get respondersYou;

  /// No description provided for @respondersJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined {time}'**
  String respondersJoined(String time);

  /// No description provided for @respondersRoleTitle.
  ///
  /// In en, this message translates to:
  /// **'Add responder or change role'**
  String get respondersRoleTitle;

  /// No description provided for @respondersRoleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a person and role.'**
  String get respondersRoleSubtitle;

  /// No description provided for @respondersAddSelf.
  ///
  /// In en, this message translates to:
  /// **'Add yourself'**
  String get respondersAddSelf;

  /// No description provided for @respondersSave.
  ///
  /// In en, this message translates to:
  /// **'Save responder'**
  String get respondersSave;

  /// No description provided for @respondersChooseRole.
  ///
  /// In en, this message translates to:
  /// **'Choose a role'**
  String get respondersChooseRole;

  /// No description provided for @respondersSelectPerson.
  ///
  /// In en, this message translates to:
  /// **'Choose a person'**
  String get respondersSelectPerson;

  /// No description provided for @alertsOccurrencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Occurrences across {count} alerts'**
  String alertsOccurrencesTitle(int count);

  /// No description provided for @alertsRange.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String alertsRange(String from, String to);

  /// No description provided for @alertsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No linked alerts'**
  String get alertsEmptyTitle;

  /// No description provided for @alertsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Alerts linked to this incident appear here.'**
  String get alertsEmptyBody;

  /// No description provided for @alertsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'×{count}'**
  String alertsCountLabel(int count);

  /// No description provided for @alertsLastAt.
  ///
  /// In en, this message translates to:
  /// **'last {time}'**
  String alertsLastAt(String time);

  /// No description provided for @alertsChartSummary.
  ///
  /// In en, this message translates to:
  /// **'Occurrence chart. {total} total occurrences from {from} to {to}.'**
  String alertsChartSummary(int total, String from, String to);

  /// No description provided for @alertsChartEmpty.
  ///
  /// In en, this message translates to:
  /// **'No occurrences in this range.'**
  String get alertsChartEmpty;

  /// No description provided for @alertDetailHeader.
  ///
  /// In en, this message translates to:
  /// **'Incident #{number}'**
  String alertDetailHeader(int number);

  /// No description provided for @alertDetailServiceKey.
  ///
  /// In en, this message translates to:
  /// **'Service key'**
  String get alertDetailServiceKey;

  /// No description provided for @alertDetailEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get alertDetailEnvironment;

  /// No description provided for @alertDetailSeverity.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get alertDetailSeverity;

  /// No description provided for @alertDetailProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get alertDetailProvider;

  /// No description provided for @alertDetailStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get alertDetailStatus;

  /// No description provided for @alertDetailDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get alertDetailDescription;

  /// No description provided for @alertDetailLabels.
  ///
  /// In en, this message translates to:
  /// **'Labels'**
  String get alertDetailLabels;

  /// No description provided for @alertDetailStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get alertDetailStarted;

  /// No description provided for @alertDetailEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get alertDetailEnded;

  /// No description provided for @alertDetailExternalId.
  ///
  /// In en, this message translates to:
  /// **'External ID'**
  String get alertDetailExternalId;

  /// No description provided for @alertDetailOpenSource.
  ///
  /// In en, this message translates to:
  /// **'Open source in {provider}'**
  String alertDetailOpenSource(String provider);

  /// No description provided for @alertDetailNoValue.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get alertDetailNoValue;

  /// No description provided for @alertDetailOccurrences.
  ///
  /// In en, this message translates to:
  /// **'Occurrences'**
  String get alertDetailOccurrences;

  /// No description provided for @actionDockTitle.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actionDockTitle;

  /// No description provided for @actionAssign.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get actionAssign;

  /// No description provided for @actionChangeSeverity.
  ///
  /// In en, this message translates to:
  /// **'Change severity'**
  String get actionChangeSeverity;

  /// No description provided for @actionAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get actionAddNote;

  /// No description provided for @actionMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge a duplicate incident'**
  String get actionMerge;

  /// No description provided for @actionResolve.
  ///
  /// In en, this message translates to:
  /// **'Resolve'**
  String get actionResolve;

  /// No description provided for @actionReopen.
  ///
  /// In en, this message translates to:
  /// **'Reopen incident'**
  String get actionReopen;

  /// No description provided for @assignTitle.
  ///
  /// In en, this message translates to:
  /// **'Assign #{number}'**
  String assignTitle(int number);

  /// No description provided for @assignSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Assignment is recorded on the timeline.'**
  String get assignSubtitle;

  /// No description provided for @assignToMe.
  ///
  /// In en, this message translates to:
  /// **'Assign to me'**
  String get assignToMe;

  /// No description provided for @assignConfirm.
  ///
  /// In en, this message translates to:
  /// **'Assign to {name}'**
  String assignConfirm(String name);

  /// No description provided for @assignNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'No responders are available yet.'**
  String get assignNoCandidates;

  /// No description provided for @severitySheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Change severity'**
  String get severitySheetTitle;

  /// No description provided for @severitySheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Recorded on the timeline'**
  String get severitySheetSubtitle;

  /// No description provided for @severityOptionSev1Title.
  ///
  /// In en, this message translates to:
  /// **'Critical outage'**
  String get severityOptionSev1Title;

  /// No description provided for @severityOptionSev1Body.
  ///
  /// In en, this message translates to:
  /// **'Core function down'**
  String get severityOptionSev1Body;

  /// No description provided for @severityOptionSev2Title.
  ///
  /// In en, this message translates to:
  /// **'Major'**
  String get severityOptionSev2Title;

  /// No description provided for @severityOptionSev2Body.
  ///
  /// In en, this message translates to:
  /// **'Many users affected'**
  String get severityOptionSev2Body;

  /// No description provided for @severityOptionSev3Title.
  ///
  /// In en, this message translates to:
  /// **'Minor'**
  String get severityOptionSev3Title;

  /// No description provided for @severityOptionSev3Body.
  ///
  /// In en, this message translates to:
  /// **'Partly degraded'**
  String get severityOptionSev3Body;

  /// No description provided for @severityOptionSev4Title.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get severityOptionSev4Title;

  /// No description provided for @severityOptionSev4Body.
  ///
  /// In en, this message translates to:
  /// **'No user impact yet'**
  String get severityOptionSev4Body;

  /// No description provided for @severityConfirm.
  ///
  /// In en, this message translates to:
  /// **'Change to {severity}'**
  String severityConfirm(String severity);

  /// No description provided for @noteSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a note'**
  String get noteSheetTitle;

  /// No description provided for @noteSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Internal only, never shown to the client'**
  String get noteSheetSubtitle;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'What did you find?'**
  String get noteHint;

  /// No description provided for @noteValidation.
  ///
  /// In en, this message translates to:
  /// **'Write a note first.'**
  String get noteValidation;

  /// No description provided for @noteSubmit.
  ///
  /// In en, this message translates to:
  /// **'Add to timeline'**
  String get noteSubmit;

  /// No description provided for @mergeSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge into #{number}'**
  String mergeSheetTitle(int number);

  /// No description provided for @mergeSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The duplicate incident is resolved and records the merge on its timeline.'**
  String get mergeSheetSubtitle;

  /// No description provided for @mergeEmpty.
  ///
  /// In en, this message translates to:
  /// **'No other open incidents to merge.'**
  String get mergeEmpty;

  /// No description provided for @mergeSelectFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a duplicate incident.'**
  String get mergeSelectFirst;

  /// No description provided for @mergeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Merge #{duplicate} into #{target}'**
  String mergeConfirm(int duplicate, int target);

  /// No description provided for @mergeLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading open incidents...'**
  String get mergeLoading;

  /// No description provided for @resolveSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Resolve #{number}'**
  String resolveSheetTitle(int number);

  /// No description provided for @resolveSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This closes the incident and records a timeline entry.'**
  String get resolveSheetSubtitle;

  /// No description provided for @resolveNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Internal resolution note'**
  String get resolveNoteLabel;

  /// No description provided for @resolveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Resolve incident'**
  String get resolveConfirm;

  /// No description provided for @reopenSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reopen #{number}'**
  String reopenSheetTitle(int number);

  /// No description provided for @reopenSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reopening moves the incident back to triggered.'**
  String get reopenSheetSubtitle;

  /// No description provided for @reopenNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get reopenNoteLabel;

  /// No description provided for @reopenConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reopen incident'**
  String get reopenConfirm;

  /// No description provided for @actionWorking.
  ///
  /// In en, this message translates to:
  /// **'Working...'**
  String get actionWorking;

  /// No description provided for @actionCompleted.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionCompleted;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @incidentTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'target {minutes} min'**
  String incidentTargetLabel(int minutes);

  /// No description provided for @alertDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Alert detail'**
  String get alertDetailTitle;

  /// No description provided for @incidentAckSummary.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged by {name}'**
  String incidentAckSummary(String name);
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
