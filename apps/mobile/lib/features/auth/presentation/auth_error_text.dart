import '../../../l10n/app_localizations.dart';
import '../domain/auth_failure.dart';
import '../domain/organisation_membership.dart';

String authErrorText(AppLocalizations l10n, Object error) {
  if (error is! AuthFailure) {
    return l10n.errorUnexpected;
  }
  return switch (error.code) {
    'invalid_credentials' => l10n.errorInvalidCredentials,
    'rate_limited' => l10n.errorRateLimited(error.retryAfterSeconds ?? 30),
    'network_error' => l10n.errorNetwork,
    'timeout' => l10n.errorTimeout,
    'validation_error' => l10n.errorValidation,
    'invitation_expired' || 'gone' => l10n.errorInvitationExpired,
    'invitation_not_found' => l10n.errorInvitationNotFound,
    'already_member' => l10n.errorAlreadyMember,
    'forbidden' => l10n.errorForbidden,
    'session_expired' || 'unauthenticated' => l10n.errorSessionExpired,
    'access_removed' => l10n.errorAccessRemoved,
    'pending_acknowledgement' => l10n.errorPendingAcknowledgement,
    'invalid_mfa_code' => l10n.errorInvalidCode,
    'invalid_recovery_code' => l10n.errorInvalidRecoveryCode,
    'invalid_reset_token' => l10n.errorInvalidResetToken,
    'mfa_not_enabled' => l10n.errorMfaNotEnabled,
    'invalid_mfa_challenge' => l10n.errorInvalidChallenge,
    _ => l10n.errorUnexpected,
  };
}

String roleLabel(AppLocalizations l10n, OrgRole role) {
  return switch (role) {
    OrgRole.owner => l10n.roleOwner,
    OrgRole.admin => l10n.roleAdmin,
    OrgRole.responder => l10n.roleResponder,
    OrgRole.observer => l10n.roleObserver,
  };
}

String roleCapabilityText(AppLocalizations l10n, OrgRole role) {
  return switch (role) {
    OrgRole.owner => l10n.roleCapabilityOwner,
    OrgRole.admin => l10n.roleCapabilityAdmin,
    OrgRole.responder => l10n.roleCapabilityResponder,
    OrgRole.observer => l10n.roleCapabilityObserver,
  };
}
