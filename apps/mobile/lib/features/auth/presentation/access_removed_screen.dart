import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../application/auth_controller.dart';
import 'auth_scaffold.dart';
import 'organisation_switcher_sheet.dart';

class AccessRemovedScreen extends ConsumerWidget {
  const AccessRemovedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(authControllerProvider).value;
    final hasOrganisations = state != null && state.organisations.isNotEmpty;

    return AuthPageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.xxxl),
          GlassSurface(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              children: [
                const AuthIconBadge(icon: Icons.lock_outline_rounded),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  l10n.accessRemovedTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.accessRemovedBody,
                  textAlign: TextAlign.center,
                  style: ReliabilityTypography.style(
                    size: 14,
                    weight: FontWeight.w400,
                    height: 1.45,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (hasOrganisations) ...[
            ReliabilityPrimaryButton(
              label: l10n.switchOrganisation,
              onPressed: () => showOrganisationSwitcher(context, ref),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          ReliabilitySecondaryButton(
            label: l10n.accessRemovedSignInAgain,
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
          ),
        ],
      ),
    );
  }
}
