import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/dashed_divider.dart';
import '../../app/widgets/framed_illustration.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/labeled_amount_row.dart';
import '../../app/widgets/ribbon_banner.dart';
import '../../app/widgets/star_row.dart';
import '../../core/content/content_bundle.dart';
import '../../core/engine/run_report.dart';
import '../../core/session/active_run.dart';
import '../../l10n/generated/app_localizations.dart';
import '../ending/ending_view.dart';

class ReportShareCard extends StatelessWidget {
  const ReportShareCard({
    super.key,
    required this.report,
    required this.run,
    required this.content,
  });

  final RunReport report;
  final ActiveRun run;
  final ContentBundle content;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final textOnScene = context.gameColors.card;
    final ending = report.outcome.ending;
    final definition = ending == null ? null : content.endingOrNull(ending);
    final closingLine = definition?.closingLine;
    return MediaQuery.withNoTextScaling(
      child: SizedBox(
        width: context.gameSizes.shareCardWidth,
        child: ColoredBox(
          color: context.gameColors.backgroundFor(GameScene.ending),
          child: Padding(
            padding: EdgeInsets.all(spacing.medium),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(strings.appTitle, style: typography.titleLarge.copyWith(color: textOnScene)),
                SizedBox(height: spacing.small),
                RibbonBanner(
                  text: definition?.title ?? '',
                  tone: isCelebratedEnding(ending) ? RibbonTone.accent : RibbonTone.neutral,
                  size: RibbonSize.display,
                ),
                SizedBox(height: spacing.mediumSmall),
                GameCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _OutcomeHeadline(report: report, run: run, content: content),
                      SizedBox(height: spacing.small),
                      _LossRows(report: report),
                      if (closingLine != null) ...[
                        SizedBox(height: spacing.small),
                        Text(closingLine, style: typography.bodyMedium),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: spacing.small),
                Text(
                  strings.shareDisclaimer,
                  style: typography.caption.copyWith(color: textOnScene),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OutcomeHeadline extends StatelessWidget {
  const _OutcomeHeadline({required this.report, required this.run, required this.content});

  final RunReport report;
  final ActiveRun run;
  final ContentBundle content;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final sizes = context.gameSizes;
    final outcome = report.outcome;
    final ending = outcome.ending;
    final illustration = ending == null ? null : content.endingOrNull(ending)?.illustration;
    final level = content.levelOrNull(run.state.levelId);
    final challengeDate = run.challengeDate;
    return Row(
      children: [
        if (illustration != null) ...[
          SizedBox(
            width: sizes.shareIllustrationWidth,
            child: FramedIllustration(
              illustration: illustration,
              aspectRatio: sizes.endingIllustrationAspect,
            ),
          ),
          SizedBox(width: spacing.medium),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StarRow(filledCount: outcome.stars),
              SizedBox(height: spacing.small),
              if (challengeDate != null)
                Text(strings.challengeTag(challengeDate.asDateTime), style: typography.labelMedium),
              if (level != null)
                Text(
                  strings.endingLevelLine(
                    level.number,
                    content.city?.locationNameFor(level.number) ?? '',
                  ),
                  style: typography.labelMedium,
                ),
              SizedBox(height: spacing.small),
              Text(strings.remainingMoneyLabel, style: typography.bodyMedium),
              Text(formatRupiah(outcome.finalMoneyRupiah), style: typography.titleLarge),
            ],
          ),
        ),
      ],
    );
  }
}

class _LossRows extends StatelessWidget {
  const _LossRows({required this.report});

  final RunReport report;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final rows = [
      (label: strings.remainingDebtLabel, amount: report.outcome.outstandingDebtRupiah),
      (
        label: strings.interestAndFeesLabel,
        amount: report.totalInterestRupiah + report.totalLateFeeRupiah,
      ),
      (label: strings.gamblingLossLabel, amount: report.gamblingLossRupiah),
      (label: strings.scamLossLabel, amount: report.investmentScamLossRupiah),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final row in rows) ...[
          const DashedDivider(),
          LabeledAmountRow(label: row.label, amount: formatRupiah(row.amount)),
        ],
      ],
    );
  }
}
