import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

enum EffectTone { positive, negative, neutral }

class EffectChip extends StatelessWidget {
  const EffectChip({super.key, required this.text, required this.tone});

  final String text;
  final EffectTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: switch (tone) {
          EffectTone.positive => colors.good,
          EffectTone.negative => colors.accent,
          EffectTone.neutral => colors.card,
        },
        borderRadius: BorderRadius.circular(shapes.radiusSmall),
        border: Border.all(color: colors.ink, width: shapes.outlineThin),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: spacing.small, vertical: spacing.extraSmall),
        child: Text(text, style: context.gameTypography.labelMedium),
      ),
    );
  }
}
