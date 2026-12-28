import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class CardTag extends StatelessWidget {
  const CardTag({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    return Align(
      alignment: Alignment.centerLeft,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(shapes.radiusSmall),
          border: Border.all(color: colors.ink, width: shapes.outlineThin),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.small, vertical: spacing.extraSmall),
          child: Text(text, style: context.gameTypography.caption),
        ),
      ),
    );
  }
}
