import 'auth_models.dart';
import 'organisation_membership.dart';
import 'auth_user.dart';

enum AuthPhase {
  restoring,
  signedOut,
  mfaRequired,
  authenticated,
  accessRemoved,
}

enum AuthNotice { sessionExpired }

final class AuthState {
  const AuthState._({
    required this.phase,
    this.user,
    this.organisations = const [],
    this.activeOrganisationId,
    this.mfaChallenge,
    this.notice,
  });

  const AuthState.restoring() : this._(phase: AuthPhase.restoring);

  const AuthState.signedOut({AuthNotice? notice})
    : this._(phase: AuthPhase.signedOut, notice: notice);

  const AuthState.mfaRequired({required MfaChallenge challenge})
    : this._(phase: AuthPhase.mfaRequired, mfaChallenge: challenge);

  const AuthState.authenticated({
    required AuthUser user,
    required List<OrganisationMembership> organisations,
    required String? activeOrganisationId,
  }) : this._(
         phase: AuthPhase.authenticated,
         user: user,
         organisations: organisations,
         activeOrganisationId: activeOrganisationId,
       );

  const AuthState.accessRemoved({
    required AuthUser user,
    required List<OrganisationMembership> organisations,
    required String? activeOrganisationId,
  }) : this._(
         phase: AuthPhase.accessRemoved,
         user: user,
         organisations: organisations,
         activeOrganisationId: activeOrganisationId,
       );

  final AuthPhase phase;
  final AuthUser? user;
  final List<OrganisationMembership> organisations;
  final String? activeOrganisationId;
  final MfaChallenge? mfaChallenge;
  final AuthNotice? notice;

  OrganisationMembership? get activeOrganisation {
    final id = activeOrganisationId;
    if (id == null) {
      return null;
    }
    for (final organisation in organisations) {
      if (organisation.organizationId == id) {
        return organisation;
      }
    }
    return null;
  }
}
