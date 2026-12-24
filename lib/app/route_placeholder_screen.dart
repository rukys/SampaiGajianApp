import 'package:material_ui/material_ui.dart';

import 'theme/game_theme_context.dart';

class RoutePlaceholderScreen extends StatelessWidget {
  const RoutePlaceholderScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final spacing = context.gameSpacing;
    return Scaffold(
      backgroundColor: colors.sceneDay,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: spacing.maxContentWidth),
            child: Padding(
              padding: EdgeInsets.all(spacing.screenEdgePhone),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.card,
                  border: Border.all(color: colors.ink, width: shapes.outlineThick),
                  borderRadius: BorderRadius.circular(shapes.radiusLarge),
                ),
                child: Padding(
                  padding: EdgeInsets.all(spacing.cardPadding),
                  child: Text(
                    title,
                    style: context.gameTypography.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
