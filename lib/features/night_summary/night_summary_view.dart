import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/dashed_divider.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/labeled_amount_row.dart';
import '../../app/widgets/rolling_rupiah.dart';
import '../../app/widgets/staged_reveal.dart';
import '../../core/content/content_bundle.dart';
import '../../core/engine/game_state.dart';
import '../../core/session/active_run.dart';
import '../../l10n/generated/app_localizations.dart';
import 'day_summary_lines.dart';
import 'receipt_timeline.dart';

class NightSummaryView extends StatelessWidget {
  const NightSummaryView({super.key, required this.run, required this.content});

  final ActiveRun run;
  final ContentBundle content;

  @override
  Widget build(BuildContext context) {
    final lines = daySummaryLines(
      run: run,
      content: content,
      strings: AppLocalizations.of(context),
    );
    final timeline = ReceiptTimeline(lineCount: lines.length);
    return StagedReveal(
      total: timeline.total,
      builder: (context, progress) =>
          _Receipt(state: run.state, lines: lines, timeline: timeline, progress: progress),
    );
  }
}

class _Receipt extends StatelessWidget {
  const _Receipt({
    required this.state,
    required this.lines,
    required this.timeline,
    required this.progress,
  });

  final GameState state;
  final List<DaySummaryLine> lines;
  final ReceiptTimeline timeline;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final feed = Offset(0, -spacing.mediumSmall);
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
          for (final (index, line) in lines.indexed)
            RevealedStage(
              progress: progress,
              shareAt: (progress) => timeline.lineShareAt(progress, index),
              startOffset: feed,
              curve: GameMotion.receiptLineCurve,
              child: Column(
                children: [
                  LabeledAmountRow(label: line.label, amount: line.amount, iconPath: line.iconPath),
                  const DashedDivider(),
                ],
              ),
            ),
          _RemainingMoney(
            moneyRupiah: state.stats.moneyRupiah,
            timeline: timeline,
            progress: progress,
          ),
          SizedBox(height: spacing.medium),
          RevealedStage(
            progress: progress,
            shareAt: timeline.billsShareAt,
            startOffset: feed,
            curve: GameMotion.receiptLineCurve,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(strings.dueTomorrowTitle, style: typography.labelMedium),
                if (debtsDueTomorrow.isEmpty)
                  Text(strings.nothingDueTomorrow, style: typography.bodyMedium),
                for (final debt in debtsDueTomorrow)
                  Text(
                    strings.debtLine(
                      debt.lenderName,
                      formatRupiah(debt.amountDueRupiah),
                      debt.dueDay,
                    ),
                    style: typography.bodyMedium,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RemainingMoney extends StatelessWidget {
  const _RemainingMoney({
    required this.moneyRupiah,
    required this.timeline,
    required this.progress,
  });

  final int moneyRupiah;
  final ReceiptTimeline timeline;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      builder: (context, child) {
        final share = timeline.countShareAt(progress.value);
        if (share == 1) {
          return RollingRupiah(amountRupiah: moneyRupiah, builder: _totalRow);
        }
        final counted = moneyRupiah * GameMotion.moneyCountCurve.transform(share);
        return _totalRow(context, formatRupiah(counted.round()));
      },
    );
  }

  Widget _totalRow(BuildContext context, String amount) {
    return LabeledAmountRow(
      label: AppLocalizations.of(context).summaryRemaining,
      amount: amount,
      isTotal: true,
    );
  }
}
