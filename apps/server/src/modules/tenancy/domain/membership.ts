export type OrgRole = 'owner' | 'admin' | 'responder' | 'observer';
export type OrgStatus = 'active' | 'suspended';

export type OrgPermission =
  | 'incident.view'
  | 'incident.respond'
  | 'incident.declare'
  | 'service.view'
  | 'client_report.view'
  | 'on_call.view'
  | 'on_call.request_override'
  | 'review.view'
  | 'review.update_action_item'
  | 'notification.manage_self'
  | 'session.manage_self'
  | 'org.manage_members'
  | 'audit.view'
  | 'catalog.manage'
  | 'integrations.manage'
  | 'ingestion.manage';

const allPermissions: readonly OrgPermission[] = [
  'incident.view',
  'incident.respond',
  'incident.declare',
  'service.view',
  'client_report.view',
  'on_call.view',
  'on_call.request_override',
  'review.view',
  'review.update_action_item',
  'notification.manage_self',
  'session.manage_self',
  'org.manage_members',
  'audit.view',
  'catalog.manage',
  'integrations.manage',
  'ingestion.manage',
];

const responderPermissions: readonly OrgPermission[] = [
  'incident.view',
  'incident.respond',
  'incident.declare',
  'service.view',
  'on_call.view',
  'on_call.request_override',
  'review.view',
  'review.update_action_item',
  'notification.manage_self',
  'session.manage_self',
];

const observerPermissions: readonly OrgPermission[] = [
  'incident.view',
  'service.view',
  'client_report.view',
  'on_call.view',
  'review.view',
  'notification.manage_self',
  'session.manage_self',
];

export function permissionsForRole(role: OrgRole): readonly OrgPermission[] {
  switch (role) {
    case 'owner':
    case 'admin':
      return allPermissions;
    case 'responder':
      return responderPermissions;
    case 'observer':
      return observerPermissions;
  }
}

export interface OrganizationMembership {
  readonly organizationId: string;
  readonly name: string;
  readonly role: OrgRole;
  readonly status: OrgStatus;
  readonly permissions: readonly OrgPermission[];
}
