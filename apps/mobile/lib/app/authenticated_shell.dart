import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../features/auth/application/auth_controller.dart';
import '../features/auth/domain/auth_state.dart';
import '../features/auth/presentation/auth_error_text.dart';
import '../features/auth/presentation/organisation_switcher_sheet.dart';
import '../features/catalog/presentation/client_detail_screen.dart';
import '../features/catalog/presentation/service_detail_screen.dart';
import '../features/catalog/presentation/services_screen.dart';
import '../features/incidents/presentation/alert_detail_screen.dart';
import '../features/incidents/presentation/declare_incident_screen.dart';
import '../features/incidents/presentation/incident_detail_screen.dart';
import '../features/incidents/presentation/incidents_screen.dart';
import '../l10n/app_localizations.dart';
import 'active_actor.dart';
import 'shell/app_shell.dart';

class AuthenticatedShell extends ConsumerWidget {
  const AuthenticatedShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authControllerProvider).value;
    if (state == null) {
      return const SizedBox.shrink();
    }
    final active = state.phase == AuthPhase.authenticated
        ? state.activeOrganisation
        : null;
    final actor = activeIncidentActor(ref);
    return AppShell(
      organisationName: active?.name,
      onSwitchOrganisation: () => showOrganisationSwitcher(context, ref),
      onSignOut: () async {
        final l10n = AppLocalizations.of(context);
        try {
          await ref.read(authControllerProvider.notifier).signOut();
        } on Object catch (error) {
          if (context.mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(authErrorText(l10n, error))));
          }
        }
      },
      tabBodies: [
        null,
        actor == null ? null : IncidentsScreen(actor: actor),
        null,
        active == null ? null : ServicesScreen(orgId: active.organizationId),
        null,
      ],
    );
  }
}

class AuthenticatedIncidentRoute extends ConsumerWidget {
  const AuthenticatedIncidentRoute({required this.incidentId, super.key});

  final String incidentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actor = activeIncidentActor(ref);
    if (actor == null) {
      return const SizedBox.shrink();
    }
    return IncidentDetailScreen(
      orgId: actor.orgId,
      incidentId: incidentId,
      actor: actor,
    );
  }
}

class AuthenticatedAlertRoute extends ConsumerWidget {
  const AuthenticatedAlertRoute({
    required this.incidentId,
    required this.alertId,
    super.key,
  });

  final String incidentId;
  final String alertId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actor = activeIncidentActor(ref);
    if (actor == null) {
      return const SizedBox.shrink();
    }
    return AlertDetailScreen(
      orgId: actor.orgId,
      incidentId: incidentId,
      alertId: alertId,
    );
  }
}

class AuthenticatedDeclareRoute extends ConsumerWidget {
  const AuthenticatedDeclareRoute({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actor = activeIncidentActor(ref);
    if (actor == null) {
      return const SizedBox.shrink();
    }
    return DeclareIncidentScreen(actor: actor);
  }
}

class AuthenticatedServiceRoute extends ConsumerWidget {
  const AuthenticatedServiceRoute({required this.serviceId, super.key});

  final String serviceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actor = activeIncidentActor(ref);
    if (actor == null) {
      return const SizedBox.shrink();
    }
    return ServiceDetailScreen(orgId: actor.orgId, serviceId: serviceId);
  }
}

class AuthenticatedClientRoute extends ConsumerWidget {
  const AuthenticatedClientRoute({required this.clientId, super.key});

  final String clientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actor = activeIncidentActor(ref);
    if (actor == null) {
      return const SizedBox.shrink();
    }
    return ClientDetailScreen(orgId: actor.orgId, clientId: clientId);
  }
}
