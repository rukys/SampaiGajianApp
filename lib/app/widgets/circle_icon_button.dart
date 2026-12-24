import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';
import 'pressable_depth.dart';

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
  });

  final Widget icon;
  final String semanticLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final shapes = context.gameShapes;
    final diameter = context.gameSizes.circleButton;
    return SizedBox(
      width: diameter,
      height: diameter + shapes.depthSmall,
      child: PressableDepth(
        semanticLabel: semanticLabel,
        onPressed: onPressed,
        faceColor: context.gameColors.card,
        depthColor: context.gameColors.ink,
        depth: shapes.depthSmall,
        borderRadius: BorderRadius.circular(diameter / 2),
        child: Center(child: icon),
      ),
    );
  }
}
