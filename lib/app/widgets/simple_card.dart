import 'package:material_ui/material_ui.dart';

import '../theme/game_theme_context.dart';

class SimpleCard extends StatelessWidget {
  const SimpleCard({super.key, required this.child, this.color});

  final Widget child;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color ?? colors.card,
        border: Border.all(color: colors.ink, width: shapes.outlineThick),
        borderRadius: BorderRadius.circular(shapes.radiusLarge),
      ),
      child: Padding(padding: EdgeInsets.all(context.gameSpacing.cardPadding), child: child),
    );
  }
}
