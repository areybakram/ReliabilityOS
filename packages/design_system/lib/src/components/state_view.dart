import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_typography.dart';
import 'glass_surface.dart';
import 'reliability_buttons.dart';

enum StateViewType { loading, empty, error, offline, forbidden }

class StateView extends StatelessWidget {
  const StateView({
    required this.type,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final StateViewType type;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final icon = switch (type) {
      StateViewType.loading => Icons.refresh_rounded,
      StateViewType.empty => Icons.inbox_outlined,
      StateViewType.error => Icons.warning_amber_rounded,
      StateViewType.offline => Icons.wifi_off_rounded,
      StateViewType.forbidden => Icons.lock_outline_rounded,
    };

    return GlassSurface(
      blur: false,
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.08),
              border: Border.all(color: AppColors.green.withValues(alpha: 0.5)),
            ),
            alignment: Alignment.center,
            child: type == StateViewType.loading
                ? const SizedBox.square(
                    dimension: 26,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.4,
                      color: AppColors.primary,
                    ),
                  )
                : Icon(
                    icon,
                    size: AppSizes.iconLarge,
                    color: AppColors.primary,
                  ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            title,
            textAlign: TextAlign.center,
            style: ReliabilityTypography.style(
              size: 20,
              weight: FontWeight.w500,
              color: AppColors.text,
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              message!,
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
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: AppSpacing.xl),
            ReliabilityPrimaryButton(
              label: actionLabel!,
              onPressed: onAction,
              expand: false,
            ),
          ],
        ],
      ),
    );
  }
}
