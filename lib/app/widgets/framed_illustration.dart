import 'package:material_ui/material_ui.dart';

import '../assets/svg_assets.dart';
import '../theme/game_theme_context.dart';
import 'game_svg.dart';

class FramedIllustration extends StatelessWidget {
  const FramedIllustration({super.key, required this.illustration, required this.aspectRatio});

  final String illustration;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final innerRadius = BorderRadius.circular(shapes.radiusMedium - shapes.outlineThick);
    return ExcludeSemantics(
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.sheet,
            borderRadius: BorderRadius.circular(shapes.radiusMedium),
            border: Border.all(color: colors.ink, width: shapes.outlineThick),
          ),
          child: Padding(
            padding: EdgeInsets.all(shapes.outlineThick),
            child: ClipRRect(
              borderRadius: innerRadius,
              child: LayoutBuilder(
                builder: (context, constraints) => GameSvg(
                  assetPath: SvgAssets.illustration(illustration),
                  size: constraints.biggest,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
