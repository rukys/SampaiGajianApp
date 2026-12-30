import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class StampLabel extends StatelessWidget {
  const StampLabel({super.key, required this.text});

  static const _tilt = -0.14;

  final String text;

  @override
  Widget build(BuildContext context) {
    final color = context.gameColors.goodText;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    return Transform.rotate(
      angle: _tilt,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(shapes.radiusSmall),
          border: Border.all(color: color, width: shapes.outlineThick),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.small, vertical: spacing.extraSmall),
          child: Text(
            text.toUpperCase(),
            style: context.gameTypography.buttonLabel.copyWith(color: color),
          ),
        ),
      ),
    );
  }
}
