import 'package:material_ui/material_ui.dart';

import '../theme/game_colors.dart';
import '../theme/game_theme_context.dart';

class CreditScoreMeter extends StatelessWidget {
  const CreditScoreMeter({
    super.key,
    required this.score,
    required this.worstScore,
    required this.label,
  });

  final int score;
  final int worstScore;
  final String label;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    return Semantics(
      container: true,
      label: label,
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              for (var value = 1; value <= worstScore; value++) ...[
                if (value > 1) SizedBox(width: spacing.extraSmall),
                Expanded(
                  child: _ScoreBox(value: value, isActive: value == score, worstScore: worstScore),
                ),
              ],
            ],
          ),
          SizedBox(height: spacing.extraSmall),
          Text(label, style: context.gameTypography.labelMedium),
        ],
      ),
    );
  }
}

class _ScoreBox extends StatelessWidget {
  const _ScoreBox({required this.value, required this.isActive, required this.worstScore});

  final int value;
  final bool isActive;
  final int worstScore;

  Color _activeColor(GameColors colors) {
    final share = value / worstScore;
    const goodShareLimit = 0.4;
    const middleShareLimit = 0.6;
    if (share <= goodShareLimit) {
      return colors.good;
    }
    if (share <= middleShareLimit) {
      return colors.sand;
    }
    return colors.accent;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    return Container(
      height: context.gameSizes.creditBox,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isActive ? _activeColor(colors) : colors.card,
        borderRadius: BorderRadius.circular(shapes.radiusSmall),
        border: Border.all(
          color: colors.ink,
          width: isActive ? shapes.outlineThick : shapes.outlineThin,
        ),
      ),
      child: Text('$value', style: context.gameTypography.labelMedium),
    );
  }
}
