import 'package:material_ui/material_ui.dart';

import '../../app/labels/game_labels.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/simple_card.dart';
import '../../core/content/day_phase.dart';
import '../../core/content/event_card.dart';
import '../../l10n/generated/app_localizations.dart';

class EventCardView extends StatelessWidget {
  const EventCardView({super.key, required this.card, required this.phase, required this.onChoose});

  final EventCard card;
  final DayPhase phase;
  final ValueChanged<int> onChoose;

  @override
  Widget build(BuildContext context) {
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    return SimpleCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppLocalizations.of(context).phaseLabel(phase).toUpperCase(),
            style: typography.labelMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: spacing.small),
          Text(card.text, style: typography.bodyLarge),
          SizedBox(height: spacing.medium),
          for (final (index, choice) in card.choices.indexed)
            Padding(
              padding: EdgeInsets.only(top: index == 0 ? 0 : spacing.small),
              child: OutlinedButton(
                onPressed: () => onChoose(index),
                child: Text(choice.label, textAlign: TextAlign.center),
              ),
            ),
        ],
      ),
    );
  }
}
