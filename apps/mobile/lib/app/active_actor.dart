import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/auth/application/auth_controller.dart';
import '../features/auth/domain/auth_state.dart';
import '../features/incidents/application/incidents_providers.dart';

IncidentActor? activeIncidentActor(WidgetRef ref) {
  final state = ref.watch(authControllerProvider).value;
  if (state == null || state.phase != AuthPhase.authenticated) {
    return null;
  }
  final organisation = state.activeOrganisation;
  final user = state.user;
  if (organisation == null || user == null) {
    return null;
  }
  return IncidentActor(
    orgId: organisation.organizationId,
    userId: user.id,
    userName: user.fullName,
    canRespond: organisation.hasPermission('incident.respond'),
    canDeclare: organisation.hasPermission('incident.declare'),
  );
}
