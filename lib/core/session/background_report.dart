import '../content/content_bundle.dart';
import '../engine/free_action_policy.dart';
import '../engine/run_report.dart';
import '../engine/run_report_builder.dart';
import 'active_run.dart';

const _maxWorkBetweenPauses = Duration(milliseconds: 8);

Future<RunReport?> reportWithoutBlocking({
  required ActiveRun run,
  required ContentBundle content,
}) async {
  await _pauseForFrame();
  final calculation = RunReportCalculation.startOrNull(
    content: content,
    levelId: run.state.levelId,
    seed: run.seed,
    choiceIndices: choiceIndicesFrom(run.logEntries),
    freeActions: recordedFreeActionsFrom(run.logEntries),
  );
  if (calculation == null) {
    return null;
  }
  final workTime = Stopwatch()..start();
  while (!calculation.isFinished) {
    calculation.evaluateNextChoice();
    if (workTime.elapsed >= _maxWorkBetweenPauses) {
      await _pauseForFrame();
      workTime.reset();
    }
  }
  return calculation.report();
}

Future<void> _pauseForFrame() => Future<void>.delayed(Duration.zero);
