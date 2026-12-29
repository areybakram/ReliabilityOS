import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color black = Color(0xFF000000);
  static const Color mint = Color(0xFFC4FFDF);
  static const Color primary = Color(0xFF5CF2A8);
  static const Color green = Color(0xFF2FC47F);
  static const Color greenDeep = Color(0xFF1E8A5A);
  static const Color greenForest = Color(0xFF14603F);
  static const Color greenNight = Color(0xFF0C3A27);
  static const Color text = Color(0xFFF1FBF5);
  static const Color textMuted = Color(0xFF93AC9F);
  static const Color ink = Color(0xFF00140C);
  static const Color surfaceSolid = Color(0xFF07120D);
  static const Color glassBorder = Color(0x21FFFFFF);
  static const Color glassHighlight = Color(0x1FFFFFFF);

  static const LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x1FC4FFDF), Color(0x0AC4FFDF)],
  );

  static const LinearGradient solidSurfaceGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0C1C14), surfaceSolid],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF7AF7B9), primary],
  );
}
