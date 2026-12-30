import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/shell/app_shell.dart';
import '../../../l10n/app_localizations.dart';
import '../application/auth_controller.dart';
import '../domain/auth_state.dart';
import '../domain/organisation_membership.dart';
import 'auth_error_text.dart';

Future<void> showOrganisationSwitcher(BuildContext context, WidgetRef ref) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheetContext) => const _OrganisationSwitcherSheet(),
  );
}

class _OrganisationSwitcherSheet extends ConsumerWidget {
  const _OrganisationSwitcherSheet();

  String _initials(String name) {
    final words = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    if (words.isEmpty) {
      return '?';
    }
    if (words.length == 1) {
      final word = words.first;
      return word.substring(0, word.length >= 2 ? 2 : 1).toUpperCase();
    }
    return (words.first[0] + words[1][0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(authControllerProvider).value;
    final organisations =
        state?.organisations ?? const <OrganisationMembership>[];
    final activeId = state?.activeOrganisationId;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: GlassSurface(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.md,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.glassBorder,
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                l10n.organisationSwitchTitle,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.organisationSwitchSubtitle,
                style: ReliabilityTypography.style(
                  size: 14,
                  color: AppColors.textMuted,
                  tabular: false,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              GlassSurface(
                blur: false,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Column(
                  children: [
                    for (var index = 0; index < organisations.length; index++)
                      _OrganisationRow(
                        organisation: organisations[index],
                        selected:
                            organisations[index].organizationId == activeId,
                        initials: _initials(organisations[index].name),
                        onTap: () async {
                          final selected = organisations[index];
                          final navigator = Navigator.of(context);
                          navigator.pop();
                          try {
                            await ref
                                .read(authControllerProvider.notifier)
                                .switchOrganisation(selected.organizationId);
                          } on Object catch (error) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(authErrorText(l10n, error)),
                                ),
                              );
                            }
                          }
                        },
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              ReliabilityPrimaryButton(
                label: l10n.done,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrganisationRow extends StatelessWidget {
  const _OrganisationRow({
    required this.organisation,
    required this.selected,
    required this.initials,
    required this.onTap,
  });

  final OrganisationMembership organisation;
  final bool selected;
  final String initials;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      button: true,
      selected: selected,
      label: organisation.name,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: AppSizes.minimumTouchTarget + 8,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.greenForest.withValues(alpha: 0.6),
                    border: Border.all(
                      color: AppColors.green.withValues(alpha: 0.5),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    initials,
                    style: ReliabilityTypography.style(
                      size: 13,
                      weight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        organisation.name,
                        style: ReliabilityTypography.style(
                          size: 16,
                          weight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        roleLabel(l10n, organisation.role),
                        style: ReliabilityTypography.style(
                          size: 13,
                          color: AppColors.textMuted,
                          tabular: false,
                        ),
                      ),
                    ],
                  ),
                ),
                if (selected)
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary,
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: AppColors.ink,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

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
    return AppShell(
      organisationName: active?.name,
      onSwitchOrganisation: () => showOrganisationSwitcher(context, ref),
      onSignOut: () => ref.read(authControllerProvider.notifier).signOut(),
    );
  }
}
