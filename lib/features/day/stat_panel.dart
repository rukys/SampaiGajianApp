import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/chat_bubble.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/stat_bar.dart';
import '../../core/engine/player_stats.dart';
import '../../l10n/generated/app_localizations.dart';
import 'character_condition.dart';
import 'reactive_avatar.dart';

class StatPanel extends StatefulWidget {
  const StatPanel({
    super.key,
    required this.stats,
    required this.characterName,
    required this.portrait,
    this.isCovered = false,
    this.involvesTemptation = false,
    this.avatarKey,
  });

  final PlayerStats stats;
  final String characterName;
  final String? portrait;
  final bool isCovered;
  final bool involvesTemptation;
  final Key? avatarKey;

  @override
  State<StatPanel> createState() => _StatPanelState();
}

class _StatPanelState extends State<StatPanel> {
  var _isGreetingOpen = false;

  @override
  void didUpdateWidget(StatPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isCovered || widget.stats != oldWidget.stats) {
      _isGreetingOpen = false;
    }
  }

  void _toggleGreeting() {
    setState(() => _isGreetingOpen = !_isGreetingOpen);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    final portrait = widget.portrait;
    return Semantics(
      container: true,
      label: strings.statusPanelSemantics(widget.characterName),
      child: GameCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (portrait != null) ...[
                  ReactiveAvatar(
                    key: widget.avatarKey,
                    portrait: portrait,
                    characterName: widget.characterName,
                    stats: widget.stats,
                    isCovered: widget.isCovered,
                    involvesTemptation: widget.involvesTemptation,
                    onGreeted: _toggleGreeting,
                  ),
                  SizedBox(width: spacing.mediumSmall),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ExcludeSemantics(
                        child: Text(
                          widget.characterName,
                          style: context.gameTypography.titleMedium,
                        ),
                      ),
                      SizedBox(height: spacing.extraSmall),
                      _StatBars(stats: widget.stats),
                    ],
                  ),
                ),
              ],
            ),
            AnimatedSize(
              duration: context.motionDuration(GameMotion.greetingOpen),
              curve: GameMotion.greetingOpenCurve,
              alignment: Alignment.topCenter,
              child: _isGreetingOpen
                  ? Padding(
                      padding: EdgeInsets.only(top: spacing.small),
                      child: Semantics(
                        container: true,
                        liveRegion: true,
                        child: ChatBubble(
                          text: greetingFor(conditionForStats(widget.stats), strings),
                          sender: ChatSender.contact,
                        ),
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBars extends StatelessWidget {
  const _StatBars({required this.stats});

  final PlayerStats stats;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final colors = context.gameColors;
    final spacing = context.gameSpacing;
    final iconSize = Size.square(context.gameSizes.statusIcon);
    return Column(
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
    );
  }
}
