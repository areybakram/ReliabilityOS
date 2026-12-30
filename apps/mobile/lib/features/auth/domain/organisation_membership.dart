enum OrgRole { owner, admin, responder, observer }

enum OrgStatus { active, suspended }

final class OrganisationMembership {
  const OrganisationMembership({
    required this.organizationId,
    required this.name,
    required this.role,
    required this.status,
    required this.permissions,
  });

  final String organizationId;
  final String name;
  final OrgRole role;
  final OrgStatus status;
  final Set<String> permissions;

  bool hasPermission(String permission) => permissions.contains(permission);
}
