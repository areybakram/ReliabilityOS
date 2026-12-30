import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    this.organisationName,
    this.onSwitchOrganisation,
    this.onSignOut,
    this.tabBodies,
    super.key,
  });

  final String? organisationName;
  final VoidCallback? onSwitchOrganisation;
  final Future<void> Function()? onSignOut;
  final List<Widget?>? tabBodies;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  final Set<int> _visitedIndexes = {0};

  static const int _tabCount = 5;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final destinations = _destinations(l10n);

    return Scaffold(
      backgroundColor: AppColors.black,
      extendBody: true,
      body: GlowBackground(
        child: Stack(
          fit: StackFit.expand,
          children: List.generate(_tabCount, (index) {
            return Offstage(
              key: ValueKey('tab-$index'),
              offstage: index != _selectedIndex,
              child: TickerMode(
                enabled: index == _selectedIndex,
                child: _visitedIndexes.contains(index)
                    ? (widget.tabBodies != null &&
                              index < widget.tabBodies!.length &&
                              widget.tabBodies![index] != null
                          ? widget.tabBodies![index]!
                          : _PlaceholderTab(
                              title: destinations[index].label,
                              message: l10n.screenComingSoon(
                                destinations[index].label,
                              ),
                              organisationName: widget.organisationName,
                              onSwitchOrganisation: widget.onSwitchOrganisation,
                              onSignOut: index == 4 ? widget.onSignOut : null,
                            ))
                    : const SizedBox.shrink(),
              ),
            );
          }),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.md,
        ),
        child: FloatingNavBar(
          currentIndex: _selectedIndex,
          destinations: destinations,
          onSelected: (index) {
            if (index == _selectedIndex) {
              return;
            }
            setState(() {
              _selectedIndex = index;
              _visitedIndexes.add(index);
            });
          },
        ),
      ),
    );
  }

  List<NavDestination> _destinations(AppLocalizations l10n) {
    return [
      NavDestination(
        label: l10n.navOverview,
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
      ),
      NavDestination(
        label: l10n.navIncidents,
        icon: Icons.warning_amber_rounded,
      ),
      NavDestination(label: l10n.navOncall, icon: Icons.schedule_rounded),
      NavDestination(label: l10n.navServices, icon: Icons.dns_outlined),
      NavDestination(
        label: l10n.navProfile,
        icon: Icons.person_outline_rounded,
        selectedIcon: Icons.person_rounded,
      ),
    ];
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({
    required this.title,
    required this.message,
    this.organisationName,
    this.onSwitchOrganisation,
    this.onSignOut,
  });

  final String title;
  final String message;
  final String? organisationName;
  final VoidCallback? onSwitchOrganisation;
  final Future<void> Function()? onSignOut;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final organisation = organisationName;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.xl,
          AppSpacing.xl,
          120,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSizes.maxContentWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (organisation != null && onSwitchOrganisation != null) ...[
                  Semantics(
                    button: true,
                    label: l10n.switchOrganisation,
                    child: InkWell(
                      onTap: onSwitchOrganisation,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      child: GlassSurface(
                        borderRadius: AppRadii.pill,
                        blur: false,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.sm,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.swap_horiz_rounded,
                              size: AppSizes.iconSmall,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Flexible(
                              child: Text(
                                organisation,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: ReliabilityTypography.style(
                                  size: 14,
                                  weight: FontWeight.w500,
                                  color: AppColors.text,
                                  tabular: false,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
                Text(title, style: theme.textTheme.headlineLarge),
                const SizedBox(height: AppSpacing.xxl),
                StateView(
                  type: StateViewType.empty,
                  title: l10n.screenNotBuiltTitle,
                  message: message,
                ),
                if (onSignOut != null) ...[
                  const SizedBox(height: AppSpacing.xxl),
                  ReliabilitySecondaryButton(
                    label: l10n.signOut,
                    icon: Icons.logout_rounded,
                    onPressed: () {
                      onSignOut!();
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
