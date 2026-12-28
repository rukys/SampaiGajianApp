import 'package:material_ui/material_ui.dart';

import '../../app/assets/svg_assets.dart';
import '../../app/labels/game_labels.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/card_tag.dart';
import '../../app/widgets/character_avatar.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_svg.dart';
import '../../app/widgets/ribbon_banner.dart';
import '../../app/widgets/temptation_ad.dart';
import '../../core/content/content_bundle.dart';
import '../../core/content/day_phase.dart';
import '../../core/content/event_card.dart';
import '../../core/engine/choice_affordability.dart';
import '../../l10n/generated/app_localizations.dart';
import '../day/advertised_temptation.dart';

class EventCardView extends StatelessWidget {
  const EventCardView({
    super.key,
    required this.card,
    required this.phase,
    required this.content,
    required this.moneyRupiah,
    required this.onChoose,
  });

  final EventCard card;
  final DayPhase phase;
  final ContentBundle content;
  final int moneyRupiah;
  final ValueChanged<int> onChoose;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    final body = _EventCardBody(
      card: card,
      content: content,
      moneyRupiah: moneyRupiah,
      onChoose: onChoose,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(child: RibbonBanner(text: strings.phaseLabel(phase))),
        SizedBox(height: spacing.small),
        if (isAdvertisedTemptation(card, content))
          TemptationAd(child: body)
        else
          GameCard(
            child: isLegalLoanOffer(card, content)
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CardTag(text: strings.loanOfferLabel),
                      SizedBox(height: spacing.small),
                      body,
                    ],
                  )
                : body,
          ),
      ],
    );
  }
}

class _EventCardBody extends StatelessWidget {
  const _EventCardBody({
    required this.card,
    required this.content,
    required this.moneyRupiah,
    required this.onChoose,
  });

  final EventCard card;
  final ContentBundle content;
  final int moneyRupiah;
  final ValueChanged<int> onChoose;

  @override
  Widget build(BuildContext context) {
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final npcId = card.npcId;
    final character = npcId == null ? null : content.city?.characterOrNull(npcId);
    final illustration = card.illustration;
    final affordableChoices = [
      for (final choice in card.choices)
        canAffordChoice(choice: choice, moneyRupiah: moneyRupiah, content: content),
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (character != null) ...[
          _CharacterLine(name: character.name, portrait: character.portrait),
          SizedBox(height: spacing.small),
        ],
        if (illustration != null) ...[
          _IllustrationFrame(assetPath: SvgAssets.illustration(illustration)),
          SizedBox(height: spacing.mediumSmall),
        ],
        Text(card.text, style: typography.bodyLarge),
        SizedBox(height: spacing.medium),
        for (final (index, choice) in card.choices.indexed) ...[
          if (index > 0) SizedBox(height: spacing.small),
          ChunkyButton(
            label: choice.label,
            onPressed: affordableChoices[index] ? () => onChoose(index) : null,
          ),
        ],
        if (affordableChoices.contains(false)) ...[
          SizedBox(height: spacing.small),
          Text(AppLocalizations.of(context).notEnoughMoneyNote, style: typography.caption),
        ],
      ],
    );
  }
}

class _CharacterLine extends StatelessWidget {
  const _CharacterLine({required this.name, required this.portrait});

  final String name;
  final String? portrait;

  @override
  Widget build(BuildContext context) {
    final portrait = this.portrait;
    return Row(
      children: [
        if (portrait != null) ...[
          CharacterAvatar(portrait: portrait, diameter: context.gameSizes.avatarSmall),
          SizedBox(width: context.gameSpacing.small),
        ],
        Expanded(
          child: Text(
            AppLocalizations.of(context).eventFromCharacter(name),
            style: context.gameTypography.labelMedium,
          ),
        ),
      ],
    );
  }
}

class _IllustrationFrame extends StatelessWidget {
  const _IllustrationFrame({required this.assetPath});

  final String assetPath;

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final innerRadius = BorderRadius.circular(shapes.radiusMedium - shapes.outlineThick);
    return ExcludeSemantics(
      child: AspectRatio(
        aspectRatio: context.gameSizes.eventIllustrationAspect,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.sheet,
            borderRadius: BorderRadius.circular(shapes.radiusMedium),
            border: Border.all(color: colors.ink, width: shapes.outlineThick),
          ),
          child: Padding(
            padding: EdgeInsets.all(shapes.outlineThick),
            child: ClipRRect(
              borderRadius: innerRadius,
              child: LayoutBuilder(
                builder: (context, constraints) =>
                    GameSvg(assetPath: assetPath, size: constraints.biggest),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
