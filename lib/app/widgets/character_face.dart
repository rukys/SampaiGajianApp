import 'package:material_ui/material_ui.dart';

import '../assets/svg_assets.dart';
import '../theme/game_theme_context.dart';
import 'game_svg.dart';

class CharacterFace extends StatelessWidget {
  const CharacterFace({super.key, required this.portrait, required this.diameter});

  final String portrait;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    final picture = GameSvg(
      assetPath: SvgAssets.illustration(portrait),
      size: Size.square(diameter),
    );
    return ClipOval(
      child: SvgAssets.isFullBody(portrait)
          ? Transform.scale(
              scale: context.gameSizes.avatarFaceScale,
              alignment: Alignment.topCenter,
              child: picture,
            )
          : picture,
    );
  }
}
