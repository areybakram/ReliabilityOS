import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';

class GlassSurface extends StatelessWidget {
  const GlassSurface({
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.xxl),
    this.borderRadius = AppRadii.card,
    this.blur = true,
    this.solid,
    this.width,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool blur;
  final bool? solid;
  final double? width;

  static bool isSolidMode(BuildContext context, {bool? override}) {
    if (override != null) {
      return override;
    }
    return MediaQuery.highContrastOf(context) ||
        MediaQuery.disableAnimationsOf(context);
  }

  @override
  Widget build(BuildContext context) {
    final useSolid = isSolidMode(context, override: solid);
    final radius = BorderRadius.circular(borderRadius);
    final inner = Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: useSolid
            ? AppColors.solidSurfaceGradient
            : AppColors.glassGradient,
        border: Border.all(color: AppColors.glassBorder),
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.center,
          colors: [
            AppColors.glassHighlight,
            AppColors.glassHighlight.withValues(alpha: 0),
          ],
        ),
      ),
      child: Padding(padding: padding, child: child),
    );

    Widget content = inner;
    if (blur && !useSolid) {
      content = ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: inner,
        ),
      );
    } else {
      content = ClipRRect(borderRadius: radius, child: inner);
    }

    return Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: useSolid
            ? const []
            : [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.32),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
      ),
      child: content,
    );
  }
}
