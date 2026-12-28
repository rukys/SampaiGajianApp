import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class CounterPill extends StatelessWidget {
  const CounterPill({super.key, required this.text, required this.semanticLabel, this.icon});

  final String text;
  final String semanticLabel;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    return Semantics(
      container: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(context.gameSizes.touchTarget),
          border: Border.all(color: colors.ink, width: shapes.outlineThick),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.mediumSmall,
            vertical: spacing.extraSmall,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon case final icon?) ...[icon, SizedBox(width: spacing.extraSmall)],
              Flexible(child: Text(text, style: context.gameTypography.buttonLabel)),
            ],
          ),
        ),
      ),
    );
  }
}
