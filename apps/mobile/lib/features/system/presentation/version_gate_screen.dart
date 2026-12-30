import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/shell/app_shell.dart';
import '../../../l10n/app_localizations.dart';
import '../application/version_gate_controller.dart';
import '../domain/version_policy.dart';

class VersionGateScreen extends ConsumerWidget {
  const VersionGateScreen({this.child, super.key});

  final Widget? child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gate = ref.watch(versionGateProvider);
    final l10n = AppLocalizations.of(context);

    return gate.when(
      loading: () => _GateScaffold(
        child: StateView(
          type: StateViewType.loading,
          title: l10n.checkingForUpdatesTitle,
          message: l10n.checkingForUpdatesBody,
        ),
      ),
      error: (error, stackTrace) => _GateScaffold(
        child: StateView(
          type: StateViewType.error,
          title: l10n.versionCheckFailedTitle,
          message: l10n.versionCheckFailedBody,
          actionLabel: l10n.retry,
          onAction: () => ref.invalidate(versionGateProvider),
        ),
      ),
      data: (decision) {
        if (!decision.updateRequired) {
          return child ?? const AppShell();
        }
        return _UpdateRequiredView(policy: decision.policy);
      },
    );
  }
}

class _GateScaffold extends StatelessWidget {
  const _GateScaffold({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: GlowBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _UpdateRequiredView extends StatelessWidget {
  const _UpdateRequiredView({required this.policy});

  final VersionPolicy policy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final webConsoleUrl = policy.webConsoleUrl;

    return _GateScaffold(
      child: GlassSurface(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.08),
                border: Border.all(
                  color: AppColors.green.withValues(alpha: 0.5),
                ),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.refresh_rounded,
                color: AppColors.primary,
                size: AppSizes.iconLarge,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              l10n.updateRequiredTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.updateRequiredBody,
              textAlign: TextAlign.center,
              style: ReliabilityTypography.style(
                size: 14,
                weight: FontWeight.w400,
                height: 1.45,
                color: AppColors.textMuted,
                tabular: false,
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            ReliabilityPrimaryButton(
              label: l10n.updateNow,
              icon: Icons.system_update_alt_rounded,
              onPressed: () => _launch(context, policy.updateUrl),
            ),
            if (webConsoleUrl != null) ...[
              const SizedBox(height: AppSpacing.md),
              ReliabilitySecondaryButton(
                label: l10n.openWebConsole,
                icon: Icons.open_in_new_rounded,
                onPressed: () => _launch(context, webConsoleUrl),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _launch(BuildContext context, Uri uri) async {
    final l10n = AppLocalizations.of(context);
    var launched = false;
    try {
      launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Exception {
      launched = false;
    }
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.couldNotOpenLink)));
    }
  }
}
