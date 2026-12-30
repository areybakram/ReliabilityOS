import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/auth/application/auth_controller.dart';
import '../features/auth/domain/auth_state.dart';
import '../features/auth/presentation/accept_invitation_screen.dart';
import '../features/auth/presentation/access_removed_screen.dart';
import '../features/auth/presentation/forgot_password_screen.dart';
import '../features/auth/presentation/mfa_screen.dart';
import '../features/auth/presentation/reset_password_screen.dart';
import '../features/auth/presentation/session_restore_screen.dart';
import '../features/auth/presentation/sign_in_screen.dart';
import '../features/system/application/version_gate_controller.dart';
import '../features/system/domain/app_update_decision.dart';
import '../features/system/presentation/version_gate_screen.dart';
import '../l10n/app_localizations.dart';
import 'authenticated_shell.dart';

class ReliabilityOsApp extends ConsumerStatefulWidget {
  const ReliabilityOsApp({super.key});

  @override
  ConsumerState<ReliabilityOsApp> createState() => _ReliabilityOsAppState();
}

class _ReliabilityOsAppState extends ConsumerState<ReliabilityOsApp> {
  final _routerRefresh = _RouterRefreshNotifier();
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = GoRouter(
      initialLocation: '/gate',
      refreshListenable: _routerRefresh,
      redirect: _redirect,
      routes: [
        GoRoute(
          path: '/gate',
          builder: (context, state) =>
              const VersionGateScreen(child: SizedBox.shrink()),
        ),
        GoRoute(
          path: '/',
          builder: (context, state) => const SessionRestoreScreen(),
        ),
        GoRoute(
          path: '/sign-in',
          builder: (context, state) => const SignInScreen(),
        ),
        GoRoute(path: '/mfa', builder: (context, state) => const MfaScreen()),
        GoRoute(
          path: '/forgot-password',
          builder: (context, state) => const ForgotPasswordScreen(),
        ),
        GoRoute(
          path: '/reset-password',
          builder: (context, state) => ResetPasswordScreen(
            token: state.uri.queryParameters['token'] ?? '',
          ),
        ),
        GoRoute(
          path: '/accept-invitation',
          builder: (context, state) => AcceptInvitationScreen(
            token: state.uri.queryParameters['token'] ?? '',
          ),
        ),
        GoRoute(
          path: '/access-removed',
          builder: (context, state) => const AccessRemovedScreen(),
        ),
        GoRoute(
          path: '/app',
          builder: (context, state) => const AuthenticatedShell(),
          routes: [
            GoRoute(
              path: 'declare-incident',
              builder: (context, state) => const AuthenticatedDeclareRoute(),
            ),
            GoRoute(
              path: 'incidents/:incidentId',
              builder: (context, state) => AuthenticatedIncidentRoute(
                incidentId: state.pathParameters['incidentId'] ?? '',
              ),
              routes: [
                GoRoute(
                  path: 'alerts/:alertId',
                  builder: (context, state) => AuthenticatedAlertRoute(
                    incidentId: state.pathParameters['incidentId'] ?? '',
                    alertId: state.pathParameters['alertId'] ?? '',
                  ),
                ),
              ],
            ),
            GoRoute(
              path: 'services/:serviceId',
              builder: (context, state) => AuthenticatedServiceRoute(
                serviceId: state.pathParameters['serviceId'] ?? '',
              ),
            ),
            GoRoute(
              path: 'clients/:clientId',
              builder: (context, state) => AuthenticatedClientRoute(
                clientId: state.pathParameters['clientId'] ?? '',
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _routerRefresh.dispose();
    super.dispose();
  }

  String? _redirect(BuildContext context, GoRouterState state) {
    final location = state.matchedLocation;
    final gate = ref.read(versionGateProvider);
    final decision = gate.value;
    if (!gate.hasValue || decision == null || decision.updateRequired) {
      return location == '/gate' ? null : '/gate';
    }

    final auth = ref.read(authControllerProvider);
    if (auth.isLoading || auth.hasError) {
      return location == '/' ? null : '/';
    }
    final authState = auth.value;
    if (authState == null) {
      return location == '/' ? null : '/';
    }

    return switch (authState.phase) {
      AuthPhase.restoring => location == '/' ? null : '/',
      AuthPhase.mfaRequired => location == '/mfa' ? null : '/mfa',
      AuthPhase.accessRemoved =>
        location == '/access-removed' ? null : '/access-removed',
      AuthPhase.authenticated =>
        location == '/app' || location.startsWith('/app/') ? null : '/app',
      AuthPhase.signedOut =>
        const {
              '/sign-in',
              '/forgot-password',
              '/reset-password',
              '/accept-invitation',
            }.contains(location)
            ? null
            : '/sign-in',
    };
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<AppUpdateDecision>>(versionGateProvider, (
      previous,
      next,
    ) {
      _routerRefresh.bump();
    });
    ref.listen<AsyncValue<AuthState>>(authControllerProvider, (previous, next) {
      _routerRefresh.bump();
    });

    final theme = ReliabilityTheme.dark();
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      themeMode: ThemeMode.dark,
      theme: theme,
      darkTheme: theme,
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }
}

class _RouterRefreshNotifier extends ChangeNotifier {
  void bump() => notifyListeners();
}
