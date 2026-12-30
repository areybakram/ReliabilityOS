import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../application/auth_controller.dart';
import 'auth_scaffold.dart';

class SessionRestoreScreen extends ConsumerWidget {
  const SessionRestoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final auth = ref.watch(authControllerProvider);

    return AuthPageScaffold(
      child: auth.when(
        loading: () => StateView(
          type: StateViewType.loading,
          title: l10n.restoringSessionTitle,
          message: l10n.restoringSessionBody,
        ),
        error: (error, stackTrace) => StateView(
          type: StateViewType.error,
          title: l10n.restoreSessionFailedTitle,
          message: l10n.restoreSessionFailedBody,
          actionLabel: l10n.retry,
          onAction: () => ref.invalidate(authControllerProvider),
        ),
        data: (state) => const SizedBox.shrink(),
      ),
    );
  }
}
