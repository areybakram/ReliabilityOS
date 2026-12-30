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

  @override
  String get authTagline => 'Sign in to receive your pages.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get signInButton => 'Sign in';

  @override
  String get forgotPasswordLink => 'Forgot password?';

  @override
  String get invitationHint =>
      'Have an invitation? Open the link in your email.';

  @override
  String get restoringSessionTitle => 'Restoring your session';

  @override
  String get restoringSessionBody => 'Checking your saved sign-in.';

  @override
  String get restoreSessionFailedTitle => 'Could not restore your session';

  @override
  String get restoreSessionFailedBody => 'Check your connection and try again.';

  @override
  String get sessionExpiredTitle => 'Sign in again';

  @override
  String get sessionExpiredBody => 'Your session ended. Sign in to continue.';

  @override
  String get fieldRequired => 'This field is required.';

  @override
  String get invalidEmail => 'Enter a valid email address.';

  @override
  String get passwordTooShort => 'Use at least 12 characters.';

  @override
  String get passwordMismatch => 'Passwords do not match.';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get errorInvalidCredentials => 'Invalid email or password.';

  @override
  String errorRateLimited(int seconds) {
    return 'Too many attempts. Try again in $seconds seconds.';
  }

  @override
  String get errorNetwork => 'Check your connection and try again.';

  @override
  String get errorTimeout => 'The request timed out. Try again.';

  @override
  String get errorUnexpected => 'Something went wrong. Try again.';

  @override
  String get errorValidation => 'Check the details and try again.';

  @override
  String get errorInvitationExpired => 'This invitation is no longer valid.';

  @override
  String get errorInvitationNotFound => 'This invitation could not be found.';

  @override
  String get errorAlreadyMember =>
      'That account already belongs to this organisation.';

  @override
  String get errorForbidden => 'You do not have permission to do that.';

  @override
  String get errorSessionExpired => 'Your session ended. Sign in again.';

  @override
  String get errorAccessRemoved =>
      'Your access changed. Switch organisation or sign in again.';

  @override
  String get errorInvalidCode => 'That code did not work. Try again.';

  @override
  String get errorInvalidRecoveryCode =>
      'That recovery code did not work. Try again.';

  @override
  String get errorInvalidResetToken =>
      'This reset link is invalid or has expired.';

  @override
  String get errorMfaNotEnabled =>
      'Two-step sign-in is not enabled for this account.';

  @override
  String get errorInvalidChallenge => 'Sign in again to continue.';

  @override
  String get mfaTitle => 'Enter your code';

  @override
  String get mfaSubtitle => 'From your authenticator app';

  @override
  String get mfaCodeLabel => '6-digit code';

  @override
  String get mfaCodeInvalid => 'Enter the 6-digit code.';

  @override
  String get mfaVerifyButton => 'Verify and continue';

  @override
  String get mfaUseRecovery => 'Use a recovery code';

  @override
  String get mfaUseAuthenticator => 'Use authenticator code';

  @override
  String get mfaRecoveryTitle => 'Use a recovery code';

  @override
  String get mfaRecoverySubtitle => 'Enter one of your saved recovery codes.';

  @override
  String get recoveryCodeLabel => 'Recovery code';

  @override
  String get mfaVerifyRecoveryButton => 'Verify recovery code';

  @override
  String get forgotPasswordTitle => 'Reset your password';

  @override
  String get forgotPasswordSubtitle => 'We email a link that works once.';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get resetLinkSent =>
      'If that address has an account, a link is on its way.';

  @override
  String get resetPasswordTitle => 'Choose a new password';

  @override
  String get resetPasswordSubtitle => 'Use at least 12 characters.';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get setPasswordButton => 'Set new password';

  @override
  String get resetPasswordSuccessTitle => 'Password updated';

  @override
  String get resetPasswordSuccessBody => 'Sign in with your new password.';

  @override
  String get goToSignIn => 'Go to sign in';

  @override
  String get missingResetTokenTitle => 'This reset link is incomplete';

  @override
  String get missingResetTokenBody => 'Open the link from your email again.';

  @override
  String get invitationLoadingTitle => 'Loading invitation';

  @override
  String get invitationLoadingBody => 'Checking the invitation details.';

  @override
  String get invitationExpiredTitle => 'Invitation unavailable';

  @override
  String get invitationExpiredBody =>
      'This invitation is no longer valid. Ask an admin for a new one.';

  @override
  String get invitationLoadFailedTitle => 'Could not load this invitation';

  @override
  String acceptInvitationJoin(String org) {
    return 'Join $org';
  }

  @override
  String acceptInvitationInvited(String inviter, String role) {
    return '$inviter invited you as $role';
  }

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get createPasswordLabel => 'Create password';

  @override
  String get passwordHint => 'Use at least 12 characters.';

  @override
  String get passwordStrengthWeak => 'Keep going';

  @override
  String get passwordStrengthMedium => 'Getting stronger';

  @override
  String get passwordStrengthStrong => 'Strong password';

  @override
  String roleCapabilityTitle(String role) {
    return 'As a $role you can';
  }

  @override
  String get roleCapabilityOwner =>
      'Manage everything in the organisation, including members, billing and ownership.';

  @override
  String get roleCapabilityAdmin =>
      'Manage members, services, integrations, schedules and policies.';

  @override
  String get roleCapabilityResponder =>
      'View, acknowledge, update and resolve incidents, and manage your own notification settings.';

  @override
  String get roleCapabilityObserver =>
      'Read incidents and reports. Operational actions are not available.';

  @override
  String get acceptInvitationButton => 'Accept and continue';

  @override
  String get roleOwner => 'Owner';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleResponder => 'Responder';

  @override
  String get roleObserver => 'Observer';

  @override
  String get organisationSwitchTitle => 'Organisations';

  @override
  String get organisationSwitchSubtitle =>
      'Switching clears cached data on this phone';

  @override
  String get done => 'Done';

  @override
  String get switchOrganisation => 'Switch organisation';

  @override
  String get signOut => 'Sign out';

  @override
  String get accessRemovedTitle => 'You cannot open this';

  @override
  String get accessRemovedBody =>
      'Your access changed, or this link is no longer valid. Nothing about the incident is shown.';

  @override
  String get accessRemovedSignInAgain => 'Sign in again';
}
