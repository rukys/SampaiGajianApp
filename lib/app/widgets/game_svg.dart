import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class GameSvg extends StatelessWidget {
  const GameSvg({
    super.key,
    required this.assetPath,
    required this.size,
    this.semanticLabel,
    this.currentColor,
    this.fit = BoxFit.contain,
  });

  final String assetPath;
  final Size size;
  final String? semanticLabel;
  final Color? currentColor;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      width: size.width,
      height: size.height,
      fit: fit,
      semanticsLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
      theme: SvgTheme(currentColor: currentColor ?? context.gameColors.ink),
    );
  }
}
