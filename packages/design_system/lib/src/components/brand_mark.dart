import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import 'glass_surface.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({this.size = 64, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      width: size,
      borderRadius: 20,
      padding: EdgeInsets.zero,
      blur: false,
      child: SizedBox.square(
        dimension: size,
        child: Icon(
          Icons.bolt_rounded,
          color: AppColors.primary,
          size: size * 0.52,
        ),
      ),
    );
  }
}
