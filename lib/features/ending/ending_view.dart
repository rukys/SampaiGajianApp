import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/bunting_flags.dart';
import '../../app/widgets/chunky_button.dart';
import '../../app/widgets/dashed_divider.dart';
import '../../app/widgets/framed_illustration.dart';
import '../../app/widgets/game_card.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/labeled_amount_row.dart';
import '../../app/widgets/ribbon_banner.dart';
import '../../app/widgets/star_row.dart';
import '../../core/content/content_bundle.dart';
import '../../core/content/ending_type.dart';
import '../../core/engine/run_report.dart';
import '../../core/session/active_run.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';

bool isCelebratedEnding(EndingType? ending) {
  return switch (ending) {
    EndingType.secure || EndingType.gettingBy => true,
    EndingType.inDebt || EndingType.burnout || EndingType.estrangedFamily || null => false,
  };
}

class EndingView extends ConsumerWidget {
  const EndingView({super.key, required this.run, required this.content});

  final ActiveRun run;
  final ContentBundle content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final ending = run.state.ending;
    final definition = ending == null ? null : content.endingOrNull(ending);
    final level = content.levelOrNull(run.state.levelId);
    final isCelebrated = isCelebratedEnding(ending);
    final report = ref.watch(runReportProvider).value;
    final illustration = definition?.illustration;
    return GameScreenFrame(
      scene: isCelebrated ? GameScene.ending : GameScene.endingPlain,
      footer: Row(
        children: [
          Expanded(
            child: ChunkyButton(
              label: strings.retryLevelButton,
              onPressed: () => ref.read(runSessionProvider.notifier).startNewRun(run.state.levelId),
            ),
          ),
          SizedBox(width: spacing.small),
          Expanded(
            child: ChunkyButton(
              label: strings.viewReportButton,
              variant: ChunkyButtonVariant.primary,
              onPressed: () => context.go(RoutePaths.report),
            ),
          ),
        ],
      ),
      children: [
        if (isCelebrated) const BuntingFlags() else SizedBox(height: spacing.medium),
        Center(
          child: RibbonBanner(
            text: definition?.title ?? '',
            tone: isCelebrated ? RibbonTone.accent : RibbonTone.neutral,
            size: RibbonSize.display,
          ),
        ),
        GameCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (level != null)
                Text(
                  strings.endingLevelLine(
                    level.number,
                    content.city?.locationNameFor(level.number) ?? '',
                  ),
                  style: typography.labelMedium,
                  textAlign: TextAlign.center,
                ),
              SizedBox(height: spacing.small),
              Center(child: StarRow(filledCount: definition?.stars ?? 0, animatesEntrance: true)),
              if (illustration != null) ...[
                SizedBox(height: spacing.mediumSmall),
                Center(
                  child: SizedBox(
                    width: context.gameSizes.endingIllustrationWidth,
                    child: FramedIllustration(
                      illustration: illustration,
                      aspectRatio: context.gameSizes.endingIllustrationAspect,
                    ),
                  ),
                ),
              ],
              SizedBox(height: spacing.mediumSmall),
              Text(definition?.text ?? '', style: typography.bodyLarge),
              SizedBox(height: spacing.mediumSmall),
              if (report == null)
                Text(strings.reportCalculating, style: typography.bodyMedium)
              else
                _OutcomeRows(report: report),
            ],
          ),
        ),
      ],
    );
  }
}

class _OutcomeRows extends StatelessWidget {
  const _OutcomeRows({required this.report});

  final RunReport report;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final outcome = report.outcome;
    final rows = [
      (label: strings.remainingMoneyLabel, amount: outcome.finalMoneyRupiah),
      (label: strings.remainingDebtLabel, amount: outcome.outstandingDebtRupiah),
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
        for (final (index, row) in rows.indexed) ...[
          if (index > 0) const DashedDivider(),
          LabeledAmountRow(label: row.label, amount: formatRupiah(row.amount)),
        ],
      ],
    );
  }
}
