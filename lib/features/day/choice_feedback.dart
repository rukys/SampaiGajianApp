import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/simple_card.dart';
import '../../core/content/content_bundle.dart';
import '../../core/engine/run_log_entry.dart';
import '../../l10n/generated/app_localizations.dart';

bool hasChoiceFeedback(List<RunLogEntry> entries) => entries.any((entry) => entry is ChoiceMade);

class ChoiceFeedback extends StatelessWidget {
  const ChoiceFeedback({super.key, required this.entries, required this.content});

  final List<RunLogEntry> entries;
  final ContentBundle content;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final spacing = context.gameSpacing;
    return SimpleCard(
      color: context.gameColors.sheet,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(strings.lastChoiceTitle, style: context.gameTypography.labelMedium),
          SizedBox(height: spacing.small),
          Wrap(
            spacing: spacing.small,
            runSpacing: spacing.small,
            children: [for (final label in _changeLabels(strings)) Chip(label: Text(label))],
          ),
        ],
      ),
    );
  }

  List<String> _changeLabels(AppLocalizations strings) {
    return [
      for (final entry in entries.whereType<ChoiceMade>()) ..._choiceLabels(entry, strings),
      for (final entry in entries.whereType<LoanTaken>())
        strings.loanReceived(
          content.loanProductOrNull(entry.loanProductId)?.lenderName ?? entry.loanProductId.value,
          formatRupiah(entry.receivedRupiah),
        ),
    ];
  }

  List<String> _choiceLabels(ChoiceMade entry, AppLocalizations strings) {
    return [
      if (entry.moneyDeltaRupiah != 0)
        strings.statChange(strings.statMoney, formatRupiahChange(entry.moneyDeltaRupiah)),
      if (entry.energyDelta != 0)
        strings.statChange(strings.statEnergy, formatSignedNumber(entry.energyDelta)),
      if (entry.moodDelta != 0)
        strings.statChange(strings.statMood, formatSignedNumber(entry.moodDelta)),
      if (entry.relationshipsDelta != 0)
        strings.statChange(strings.statRelationships, formatSignedNumber(entry.relationshipsDelta)),
    ];
  }
}
