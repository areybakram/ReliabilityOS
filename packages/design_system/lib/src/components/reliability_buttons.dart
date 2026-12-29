import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_typography.dart';

class ReliabilityPrimaryButton extends StatelessWidget {
  const ReliabilityPrimaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;
    final buttonStyle = FilledButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.ink,
      disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.35),
      disabledForegroundColor: AppColors.ink.withValues(alpha: 0.55),
      minimumSize: const Size.fromHeight(AppSizes.controlHeight),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xxl,
        vertical: AppSpacing.lg,
      ),
      shape: const StadiumBorder(),
      textStyle: ReliabilityTypography.style(
        size: 16,
        weight: FontWeight.w600,
        color: AppColors.ink,
      ),
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
    );

    final child = isLoading
        ? const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              color: AppColors.ink,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AppSizes.iconSmall, color: AppColors.ink),
                const SizedBox(width: AppSpacing.sm),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ReliabilityTypography.style(
                    size: 16,
                    weight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          );

    final button = FilledButton(
      onPressed: enabled ? onPressed : null,
      style: buttonStyle,
      child: child,
    );

    final constrained = expand
        ? SizedBox(width: double.infinity, child: button)
        : button;
    final glow = usePrimaryGlow(enabled: enabled, child: constrained);
    return Semantics(button: true, enabled: enabled, label: label, child: glow);
  }

  Widget usePrimaryGlow({required bool enabled, required Widget child}) {
    if (!enabled) {
      return child;
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadii.pill),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.26),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class ReliabilitySecondaryButton extends StatelessWidget {
  const ReliabilitySecondaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.expand = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final style = TextButton.styleFrom(
      foregroundColor: AppColors.text,
      disabledForegroundColor: AppColors.textMuted,
      backgroundColor: AppColors.glassBorder.withValues(alpha: 0.5),
      minimumSize: const Size.fromHeight(AppSizes.controlHeight),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xxl,
        vertical: AppSpacing.lg,
      ),
      shape: const StadiumBorder(
        side: BorderSide(color: AppColors.glassBorder, width: 1),
      ),
      textStyle: ReliabilityTypography.style(
        size: 16,
        weight: FontWeight.w500,
        color: AppColors.text,
      ),
      overlayColor: AppColors.primary.withValues(alpha: 0.1),
    );
    final button = TextButton(
      onPressed: onPressed,
      style: style,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: AppSizes.iconSmall, color: AppColors.text),
            const SizedBox(width: AppSpacing.sm),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ReliabilityTypography.style(
                size: 16,
                weight: FontWeight.w500,
                color: AppColors.text,
              ),
            ),
          ),
        ],
      ),
    );
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: label,
      child: expand ? SizedBox(width: double.infinity, child: button) : button,
    );
  }
}
