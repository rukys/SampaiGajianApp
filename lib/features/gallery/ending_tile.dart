import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/pressable_depth.dart';
import '../../app/widgets/star_row.dart';
import '../../core/content/ending_definition.dart';
import '../../l10n/generated/app_localizations.dart';

class SeenEndingTile extends StatelessWidget {
  const SeenEndingTile({super.key, required this.ending, required this.onPressed});

  final EndingDefinition ending;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final sizes = context.gameSizes;
    final spacing = context.gameSpacing;
    final illustration = ending.illustration;
    return Column(
      children: [
        PressableDepth(
          semanticLabel: AppLocalizations.of(context).endingTileSemantics(ending.title),
          onPressed: onPressed,
          faceColor: colors.sheet,
          depthColor: colors.ink,
          depth: shapes.depthSmall,
          borderRadius: BorderRadius.circular(shapes.radiusMedium),
          child: AspectRatio(
            aspectRatio: sizes.endingIllustrationAspect,
            child: illustration == null
                ? null
                : LayoutBuilder(
                    builder: (context, constraints) => GameSvg(
                      assetPath: SvgAssets.illustration(illustration),
                      size: constraints.biggest,
                      fit: BoxFit.cover,
                    ),
                  ),
          ),
        ),
        SizedBox(height: spacing.small),
        ExcludeSemantics(
          child: Text(
            ending.title,
            style: context.gameTypography.titleMedium,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: spacing.extraSmall),
        StarRow(filledCount: ending.stars, starSize: sizes.starSmall),
      ],
    );
  }
}

class UnseenEndingTile extends StatelessWidget {
  const UnseenEndingTile({super.key, required this.hint});

  final String hint;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final typography = context.gameTypography;
    return Semantics(
      container: true,
      label: strings.unseenEndingSemantics(hint),
      excludeSemantics: true,
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: context.gameSizes.endingIllustrationAspect,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.disabled,
                borderRadius: BorderRadius.circular(shapes.radiusMedium),
                border: Border.all(color: colors.ink, width: shapes.outlineThick),
              ),
              child: Center(child: Text(strings.unseenEndingMark, style: typography.displayLarge)),
            ),
          ),
          SizedBox(height: context.gameSpacing.small),
          Text(hint, style: typography.bodyMedium, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
