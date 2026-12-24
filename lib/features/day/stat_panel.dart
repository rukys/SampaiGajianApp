import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/simple_card.dart';
import '../../core/engine/player_stats.dart';
import '../../l10n/generated/app_localizations.dart';

class StatPanel extends StatelessWidget {
  const StatPanel({super.key, required this.stats});

  final PlayerStats stats;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final colors = context.gameColors;
    return SimpleCard(
      child: Column(
        children: [
          _StatBar(label: strings.statEnergy, value: stats.energy, color: colors.energyBarFill),
          _StatBar(label: strings.statMood, value: stats.mood, color: colors.moodBarFill),
          _StatBar(
            label: strings.statRelationships,
            value: stats.relationships,
            color: colors.relationshipsBarFill,
          ),
        ],
      ),
    );
  }
}

class _StatBar extends StatelessWidget {
  const _StatBar({required this.label, required this.value, required this.color});

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    final description = AppLocalizations.of(context).statValue(label, value);
    return Semantics(
      label: description,
      excludeSemantics: true,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: spacing.extraSmall),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(description, style: context.gameTypography.labelMedium),
            SizedBox(height: spacing.extraSmall),
            LinearProgressIndicator(
              value: value / maxStatValue,
              color: color,
              backgroundColor: context.gameColors.sheet,
              minHeight: spacing.mediumSmall,
              borderRadius: BorderRadius.circular(context.gameShapes.radiusSmall),
            ),
          ],
        ),
      ),
    );
  }
}
