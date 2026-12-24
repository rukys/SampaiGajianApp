import 'package:material_ui/material_ui.dart';

import '../assets/svg_assets.dart';
import '../theme/game_theme_context.dart';
import 'game_svg.dart';
import 'pressable_depth.dart';
import 'star_row.dart';

enum LevelNodeState { locked, open, completed }

class LevelNode extends StatelessWidget {
  const LevelNode({
    super.key,
    required this.levelNumber,
    required this.state,
    required this.semanticLabel,
    required this.onPressed,
    this.bestStars = 0,
  });

  final int levelNumber;
  final LevelNodeState state;
  final String semanticLabel;
  final VoidCallback? onPressed;
  final int bestStars;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final sizes = context.gameSizes;
    final shapes = context.gameShapes;
    final (face, depth) = switch (state) {
      LevelNodeState.locked => (colors.card, colors.ink),
      LevelNodeState.open => (colors.accent, colors.accentDepth),
      LevelNodeState.completed => (colors.primary, colors.primaryDepth),
    };
    final content = switch (state) {
      LevelNodeState.locked => GameSvg(assetPath: SvgAssets.lock, size: Size.square(sizes.appIcon)),
      LevelNodeState.open || LevelNodeState.completed => Text(
        '$levelNumber',
        style: context.gameTypography.displayMedium.copyWith(fontSize: sizes.levelNodeNumber),
      ),
    };
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: sizes.levelNode,
          height: sizes.levelNode + shapes.depth,
          child: PressableDepth(
            semanticLabel: semanticLabel,
            onPressed: onPressed,
            faceColor: face,
            depthColor: depth,
            depth: shapes.depth,
            borderRadius: BorderRadius.circular(sizes.levelNode / 2),
            child: Center(child: content),
          ),
        ),
        if (state == LevelNodeState.completed) ...[
          SizedBox(height: context.gameSpacing.extraSmall),
          ExcludeSemantics(
            child: StarRow(filledCount: bestStars, starSize: sizes.starSmall),
          ),
        ],
      ],
    );
  }
}
