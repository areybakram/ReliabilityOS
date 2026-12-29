import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_typography.dart';

enum SeverityLevel {
  sev1('SEV1', 4),
  sev2('SEV2', 3),
  sev3('SEV3', 2),
  sev4('SEV4', 1);

  const SeverityLevel(this.label, this.activeBars);

  final String label;
  final int activeBars;
}

class SeverityBadge extends StatelessWidget {
  const SeverityBadge({required this.level, super.key});

  final SeverityLevel level;

  @override
  Widget build(BuildContext context) {
    final _SeverityStyle style = _styleFor(level);
    return Semantics(
      label: level.label,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: style.background,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          border: style.border == null
              ? null
              : Border.all(color: style.border!),
          boxShadow: style.glow == null
              ? null
              : [
                  BoxShadow(
                    color: style.glow!.withValues(alpha: 0.32),
                    blurRadius: 18,
                    spreadRadius: 1,
                  ),
                ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SignalBars(
              activeCount: level.activeBars,
              activeColor: style.foreground,
              inactiveColor: style.inactiveBar,
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              level.label,
              style: ReliabilityTypography.style(
                size: 13,
                weight: FontWeight.w600,
                color: style.foreground,
                tabular: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _SeverityStyle _styleFor(SeverityLevel level) {
    return switch (level) {
      SeverityLevel.sev1 => const _SeverityStyle(
        background: AppColors.mint,
        foreground: AppColors.ink,
        inactiveBar: Color(0x3300140C),
        glow: AppColors.mint,
      ),
      SeverityLevel.sev2 => const _SeverityStyle(
        background: AppColors.primary,
        foreground: AppColors.ink,
        inactiveBar: Color(0x3300140C),
        glow: AppColors.primary,
      ),
      SeverityLevel.sev3 => const _SeverityStyle(
        background: Color(0x0F5CF2A8),
        foreground: AppColors.mint,
        border: AppColors.green,
        inactiveBar: Color(0x332FC47F),
      ),
      SeverityLevel.sev4 => const _SeverityStyle(
        background: Color(0x0FFFFFFF),
        foreground: AppColors.textMuted,
        border: Color(0x5593AC9F),
        inactiveBar: Color(0x3393AC9F),
      ),
    };
  }
}

class _SeverityStyle {
  const _SeverityStyle({
    required this.background,
    required this.foreground,
    required this.inactiveBar,
    this.border,
    this.glow,
  });

  final Color background;
  final Color foreground;
  final Color inactiveBar;
  final Color? border;
  final Color? glow;
}

class _SignalBars extends StatelessWidget {
  const _SignalBars({
    required this.activeCount,
    required this.activeColor,
    required this.inactiveColor,
  });

  final int activeCount;
  final Color activeColor;
  final Color inactiveColor;

  static const List<double> _heights = [6, 9, 12, 15];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _heights.last,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: List.generate(_heights.length, (index) {
          final active = index < activeCount;
          return Padding(
            padding: EdgeInsets.only(left: index == 0 ? 0 : 2.5),
            child: Container(
              width: 3,
              height: _heights[index],
              decoration: BoxDecoration(
                color: active ? activeColor : inactiveColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }
}
