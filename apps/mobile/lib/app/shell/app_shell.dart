import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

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
                    ? _PlaceholderTab(
                        title: destinations[index].label,
                        message: l10n.screenComingSoon(
                          destinations[index].label,
                        ),
                      )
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
  const _PlaceholderTab({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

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
                Text(title, style: theme.textTheme.headlineLarge),
                const SizedBox(height: AppSpacing.xxl),
                StateView(
                  type: StateViewType.empty,
                  title: l10n.screenNotBuiltTitle,
                  message: message,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
