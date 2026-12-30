import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/dashed_divider.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/labeled_amount_row.dart';
import '../../core/content/content_bundle.dart';
import '../../core/session/active_run.dart';
import '../../l10n/generated/app_localizations.dart';
import 'day_summary_lines.dart';

class NightSummaryView extends StatelessWidget {
  const NightSummaryView({super.key, required this.run, required this.content});

  final ActiveRun run;
  final ContentBundle content;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final state = run.state;
    final lines = daySummaryLines(run: run, content: content, strings: strings);
    final tomorrow = state.dayNumber + 1;
    final debtsDueTomorrow = state.debtLedger.debts.where((debt) => debt.dueDay == tomorrow);
    return GameCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            strings.nightSummaryTitle(state.dayNumber),
            style: typography.titleMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: spacing.small),
          if (lines.isEmpty) Text(strings.summaryNoMoneyChange, style: typography.bodyMedium),
          for (final line in lines) ...[
            LabeledAmountRow(label: line.label, amount: line.amount, iconPath: line.iconPath),
            const DashedDivider(),
          ],
          LabeledAmountRow(
            label: strings.summaryRemaining,
            amount: formatRupiah(state.stats.moneyRupiah),
            isTotal: true,
          ),
          SizedBox(height: spacing.medium),
          Text(strings.dueTomorrowTitle, style: typography.labelMedium),
          if (debtsDueTomorrow.isEmpty)
            Text(strings.nothingDueTomorrow, style: typography.bodyMedium),
          for (final debt in debtsDueTomorrow)
            Text(
              strings.debtLine(debt.lenderName, formatRupiah(debt.amountDueRupiah), debt.dueDay),
              style: typography.bodyMedium,
            ),
        ],
      ),
    );
  }
}
