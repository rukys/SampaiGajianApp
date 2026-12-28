import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/stat_bar.dart';
import '../../core/engine/player_stats.dart';
import '../../l10n/generated/app_localizations.dart';

class StatPanel extends StatelessWidget {
  const StatPanel({
    super.key,
    required this.stats,
    required this.characterName,
    required this.portrait,
  });

  final PlayerStats stats;
  final String characterName;
  final String? portrait;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final colors = context.gameColors;
    final sizes = context.gameSizes;
    final spacing = context.gameSpacing;
    final iconSize = Size.square(sizes.statusIcon);
    final portrait = this.portrait;
    return Semantics(
      container: true,
      label: strings.statusPanelSemantics(characterName),
      child: GameCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (portrait != null) ...[
              _Avatar(assetPath: SvgAssets.illustration(portrait)),
              SizedBox(width: spacing.mediumSmall),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  StatBar(
                    label: strings.statEnergy,
                    value: stats.energy,
                    maxValue: maxStatValue,
                    fillColor: colors.energyBarFill,
                    icon: GameSvg(assetPath: SvgAssets.energy, size: iconSize),
                  ),
                  SizedBox(height: spacing.small),
                  StatBar(
                    label: strings.statMood,
                    value: stats.mood,
                    maxValue: maxStatValue,
                    fillColor: colors.moodBarFill,
                    icon: GameSvg(assetPath: SvgAssets.mood, size: iconSize),
                  ),
                  SizedBox(height: spacing.small),
                  StatBar(
                    label: strings.statRelationships,
                    value: stats.relationships,
                    maxValue: maxStatValue,
                    fillColor: colors.relationshipsBarFill,
                    icon: GameSvg(assetPath: SvgAssets.relationships, size: iconSize),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.assetPath});

  final String assetPath;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final diameter = context.gameSizes.avatarLarge;
    return ExcludeSemantics(
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          color: colors.sheet,
          shape: BoxShape.circle,
          border: Border.all(color: colors.ink, width: context.gameShapes.outlineThick),
        ),
        child: ClipOval(
          child: GameSvg(assetPath: assetPath, size: Size.square(diameter)),
        ),
      ),
    );
  }
}
