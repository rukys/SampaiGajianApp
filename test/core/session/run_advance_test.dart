import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/engine/player_action.dart';
import 'package:sampai_gajian/core/engine/step_result.dart';
import 'package:sampai_gajian/core/session/active_run.dart';
import 'package:sampai_gajian/core/session/run_advance.dart';
import 'package:test/test.dart';

import '../test_content.dart';

ContentBundle _content() => testBundle(cards: [testCard('lunch')]);

ActiveRun _started(ContentBundle content) {
  final run = startActiveRun(content: content, levelId: testLevelId, seed: 4);
  return run ?? (throw StateError('run missing'));
}

RunAdvanced _advanced(RunAdvance advance) {
  expect(advance, isA<RunAdvanced>());
  return advance as RunAdvanced;
}

ActiveRun _toNight(ActiveRun run, ContentBundle content) {
  var current = run;
  while (current.state.phase != DayPhase.night || current.state.hasPendingCard) {
    final action = current.state.hasPendingCard
        ? const PlayerAction.choiceSelected(choiceIndex: 0)
        : const PlayerAction.phaseEnded();
    current = _advanced(advanceRun(current, action, content)).run;
  }
  return current;
}

void main() {
  test('a new run starts on day 1 and remembers its seed', () {
    final run = _started(_content());
    expect(run.seed, 4);
    expect(run.state.dayNumber, 1);
    expect(run.lastStepEntries, run.logEntries);
  });

  test('an unknown level gives no run', () {
    final run = startActiveRun(content: _content(), levelId: const LevelId('nope'), seed: 1);
    expect(run, isNull);
  });

  test('steps within a day are not saved', () {
    final content = _content();
    final advance = _advanced(
      advanceRun(_started(content), const PlayerAction.phaseEnded(), content),
    );
    expect(advance.shouldSave, isFalse);
    expect(advance.run.state.phase, isNot(DayPhase.morning));
  });

  test('ending a day asks for a save and keeps the full log', () {
    final content = _content();
    final night = _toNight(_started(content), content);
    final advance = _advanced(advanceRun(night, const PlayerAction.dayEnded(), content));
    expect(advance.shouldSave, isTrue);
    expect(advance.run.state.dayNumber, 2);
    expect(
      advance.run.logEntries.length,
      night.logEntries.length + advance.run.lastStepEntries.length,
    );
  });

  test('a rejected action is reported without changing the run', () {
    final content = _content();
    final advance = advanceRun(_started(content), const PlayerAction.dayEnded(), content);
    expect(advance, isA<RunAdvanceRejected>());
    expect((advance as RunAdvanceRejected).reason, StepRejection.actionNotAllowedInPhase);
  });

  test('a run restored from a save continues the same way', () {
    final content = _content();
    final run = _toNight(_started(content), content);
    final restored = ActiveRun.fromSave(run.toSave(contentFingerprint: 1), content);
    final original = _advanced(advanceRun(run, const PlayerAction.dayEnded(), content));
    final continued = _advanced(advanceRun(restored, const PlayerAction.dayEnded(), content));
    expect(continued.run.state, original.run.state);
  });

  test('a saved card that no longer exists is skipped', () {
    final content = _content();
    final run = _started(content);
    final save = run
        .toSave(contentFingerprint: 1)
        .copyWith(state: run.state.copyWith(pendingEventIds: const [EventId('removed_card')]));
    expect(ActiveRun.fromSave(save, content).state.pendingEventIds, isEmpty);
  });
}
