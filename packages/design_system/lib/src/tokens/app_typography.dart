import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class ReliabilityTypography {
  static const String packageName = 'design_system';
  static const String rawFamily = 'Outfit';
  static const String family = 'packages/$packageName/$rawFamily';
  static const List<FontFeature> tabularFigures = [
    FontFeature.tabularFigures(),
  ];

  static TextStyle style({
    required double size,
    FontWeight weight = FontWeight.w400,
    double? height,
    double? letterSpacing,
    Color color = AppColors.text,
    bool tabular = true,
  }) {
    return TextStyle(
      fontFamily: rawFamily,
      package: packageName,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      color: color,
      fontFeatures: tabular ? tabularFigures : null,
    );
  }

  static TextTheme textTheme() {
    return TextTheme(
      displayLarge: style(
        size: 56,
        weight: FontWeight.w300,
        height: 1.02,
        letterSpacing: -1.2,
      ),
      displayMedium: style(
        size: 44,
        weight: FontWeight.w300,
        height: 1.04,
        letterSpacing: -0.8,
      ),
      displaySmall: style(
        size: 36,
        weight: FontWeight.w300,
        height: 1.06,
        letterSpacing: -0.5,
      ),
      headlineLarge: style(
        size: 32,
        weight: FontWeight.w500,
        height: 1.12,
        letterSpacing: -0.4,
      ),
      headlineMedium: style(
        size: 28,
        weight: FontWeight.w500,
        height: 1.14,
        letterSpacing: -0.2,
      ),
      headlineSmall: style(size: 24, weight: FontWeight.w500, height: 1.18),
      titleLarge: style(size: 20, weight: FontWeight.w500, height: 1.25),
      titleMedium: style(size: 16, weight: FontWeight.w500, height: 1.3),
      titleSmall: style(size: 14, weight: FontWeight.w500, height: 1.3),
      bodyLarge: style(size: 16, weight: FontWeight.w400, height: 1.45),
      bodyMedium: style(size: 14, weight: FontWeight.w400, height: 1.45),
      bodySmall: style(size: 12, weight: FontWeight.w400, height: 1.4),
      labelLarge: style(size: 15, weight: FontWeight.w500, height: 1.2),
      labelMedium: style(
        size: 12,
        weight: FontWeight.w500,
        height: 1.2,
        letterSpacing: 0.2,
      ),
      labelSmall: style(
        size: 11,
        weight: FontWeight.w500,
        height: 1.2,
        letterSpacing: 0.3,
      ),
    );
  }

  static TextStyle get navLabel =>
      style(size: 11, weight: FontWeight.w500, height: 1.2);

  static TextStyle get caption => style(
    size: 12,
    weight: FontWeight.w400,
    height: 1.35,
    color: AppColors.textMuted,
    tabular: false,
  );

  static TextStyle get metric =>
      style(size: 40, weight: FontWeight.w300, height: 1.02);
}
