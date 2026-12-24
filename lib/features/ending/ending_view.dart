import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/formatting/rupiah_format.dart';
import '../../app/route_paths.dart';
import '../../app/theme/game_scene.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/game_screen_frame.dart';
import '../../app/widgets/labeled_amount_row.dart';
import '../../app/widgets/simple_card.dart';
import '../../core/content/content_bundle.dart';
import '../../core/content/ending_definition.dart';
import '../../core/engine/run_report.dart';
import '../../core/session/active_run.dart';
import '../../core/session/session_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import '../report/report_view.dart';

class EndingView extends ConsumerStatefulWidget {
  const EndingView({super.key, required this.run, required this.content});

  final ActiveRun run;
  final ContentBundle content;

  @override
  ConsumerState<EndingView> createState() => _EndingViewState();
}

class _EndingViewState extends ConsumerState<EndingView> {
  bool _isReportVisible = false;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final ending = widget.run.state.ending;
    final definition = ending == null ? null : widget.content.endingOrNull(ending);
    final report = ref.watch(runReportProvider);
    return GameScreenFrame(
      scene: GameScene.ending,
      children: [
        SimpleCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                definition?.title ?? '',
                style: typography.displayMedium,
                textAlign: TextAlign.center,
              ),
              Text(
                strings.endingStars(definition?.stars ?? 0, maxEndingStars),
                style: typography.titleMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: context.gameSpacing.small),
              Text(definition?.text ?? '', style: typography.bodyLarge),
              const Divider(),
              if (report == null)
                Text(strings.reportCalculating, style: typography.bodyMedium)
              else
                _OutcomeRows(report: report),
            ],
          ),
        ),
        if (_isReportVisible && report != null) ReportView(report: report, content: widget.content),
        OutlinedButton(
          onPressed: () => setState(() => _isReportVisible = !_isReportVisible),
          child: Text(_isReportVisible ? strings.hideReportButton : strings.viewReportButton),
        ),
        FilledButton(
          onPressed: () =>
              ref.read(runSessionProvider.notifier).startNewRun(widget.run.state.levelId),
          child: Text(strings.playAgainButton),
        ),
        TextButton(onPressed: () => context.go(RoutePaths.menu), child: Text(strings.menuButton)),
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
    return Column(
      children: [
        LabeledAmountRow(
          label: strings.remainingMoneyLabel,
          amount: formatRupiah(outcome.finalMoneyRupiah),
        ),
        LabeledAmountRow(
          label: strings.remainingDebtLabel,
          amount: formatRupiah(outcome.outstandingDebtRupiah),
        ),
        LabeledAmountRow(
          label: strings.interestAndFeesLabel,
          amount: formatRupiah(report.totalInterestRupiah + report.totalLateFeeRupiah),
        ),
        LabeledAmountRow(
          label: strings.gamblingLossLabel,
          amount: formatRupiah(report.gamblingLossRupiah),
        ),
        LabeledAmountRow(
          label: strings.scamLossLabel,
          amount: formatRupiah(report.investmentScamLossRupiah),
        ),
      ],
    );
  }
}
