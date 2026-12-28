import 'package:material_ui/material_ui.dart';

import '../assets/svg_assets.dart';
import '../theme/game_theme_context.dart';
import 'game_svg.dart';

class CharacterAvatar extends StatelessWidget {
  const CharacterAvatar({super.key, required this.portrait, required this.diameter});

  final String portrait;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    return ExcludeSemantics(
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          color: colors.sheet,
          shape: BoxShape.circle,
          border: Border.all(color: colors.ink, width: context.gameShapes.outlineThin),
        ),
        child: ClipOval(
          child: GameSvg(assetPath: SvgAssets.illustration(portrait), size: Size.square(diameter)),
        ),
      ),
    );
  }
}
