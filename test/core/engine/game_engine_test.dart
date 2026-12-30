import 'dart:convert';

import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/day_plan.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/phase_plan.dart';
import 'package:sampai_gajian/core/content/stat_effects.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/game_engine.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';
import 'package:sampai_gajian/core/engine/player_action.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/run_start.dart';
import 'package:sampai_gajian/core/engine/step_result.dart';
import 'package:sampai_gajian/core/engine/scheduled_follow_up.dart';
import 'package:test/test.dart';

import '../test_content.dart';

ContentBundle _variedBundle() {
  final level = testLevel(
    daysPerRun: 5,
    dayPlan: const DayPlan(
      morning: PhasePlan(minRandomCards: 0, maxRandomCards: 1),
      events: PhasePlan(minRandomCards: 1, maxRandomCards: 2),
      night: PhasePlan(minRandomCards: 0, maxRandomCards: 1),
    ),
  );
  return testBundle(
    level: level,
    cards: [
      testCard('coffee', phase: DayPhase.morning),
      testCard(
        'lunch',
        choices: [
          testChoice(effects: const StatEffects(moneyRupiah: -30000, energy: 5)),
          testChoice(effects: const StatEffects(moneyRupiah: -10000, mood: -5)),
        ],
      ),
      testCard('mall', category: EventCategory.shopping),
      testCard(
        'loan_offer',
        category: EventCategory.temptation,
        choices: [
          testChoice(takeLoan: testLoanProductId),
          testChoice(),
        ],
      ),
      testCard('call_home', phase: DayPhase.night, category: EventCategory.family),
    ],
  );
}

GameState _startedState(ContentBundle content, int seed) {
  return (startRun(content: content, levelId: testLevelId, seed: seed) as RunStarted).state;
}

void main() {
  test('the same seed and choices give the same run', () {
    final content = _variedBundle();
    final first = playUntilEnd(
      state: _startedState(content, 77),
      content: content,
      policy: firstChoicePolicy,
    );
    final second = playUntilEnd(
      state: _startedState(content, 77),
      content: content,
      policy: firstChoicePolicy,
    );
    expect(first.finalState, second.finalState);
    expect(first.logEntries, second.logEntries);
    expect(first.finalState.hasEnded, isTrue);
    expect(first.rejection, isNull);
  });

  test('game state survives a JSON round trip mid-run', () {
    final content = _variedBundle();
    final partway = playUntilEnd(
      state: _startedState(content, 5),
      content: content,
      policy: firstChoicePolicy,
    ).statesBeforeChoices.last;
    final encoded = jsonEncode(partway.toJson());
    final decoded = GameState.fromJson(jsonDecode(encoded) as Map<String, Object?>);
    expect(decoded, partway);
  });

  test('a run finished with JSON saves in between matches an unbroken run', () {
    final content = _variedBundle();
    final unbroken = playUntilEnd(
      state: _startedState(content, 12),
      content: content,
      policy: firstChoicePolicy,
    );
    var state = _startedState(content, 12);
    for (var step = 0; step < 1000 && !state.hasEnded; step++) {
      final action = state.hasPendingCard
          ? const PlayerAction.choiceSelected(choiceIndex: 0)
          : state.phase == DayPhase.night
          ? const PlayerAction.dayEnded()
          : const PlayerAction.phaseEnded();
      final result = applyAction(state, action, content) as StepApplied;
      final saved = jsonEncode(result.state.toJson());
      state = GameState.fromJson(jsonDecode(saved) as Map<String, Object?>);
    }
    expect(state, unbroken.finalState);
  });

  test('ending a phase with a card still pending is rejected', () {
    final content = testBundle(cards: [testCard('lunch')]);
    final state = testState(pendingEventIds: [testCard('lunch').id]);
    final result = applyAction(state, const PlayerAction.phaseEnded(), content);
    expect((result as StepRejected).reason, StepRejection.cardsStillPending);
  });

  test('ending the day before night is rejected', () {
    final result = applyAction(testState(), const PlayerAction.dayEnded(), testBundle());
    expect((result as StepRejected).reason, StepRejection.actionNotAllowedInPhase);
  });

  test('choosing without a card is rejected', () {
    final result = applyAction(
      testState(),
      const PlayerAction.choiceSelected(choiceIndex: 0),
      testBundle(),
    );
    expect((result as StepRejected).reason, StepRejection.noCardToChoose);
  });

  test('no action is accepted after the run ended', () {
    final content = _variedBundle();
    final ended = playUntilEnd(
      state: _startedState(content, 3),
      content: content,
      policy: firstChoicePolicy,
    ).finalState;
    final result = applyAction(ended, const PlayerAction.phaseEnded(), content);
    expect((result as StepRejected).reason, StepRejection.runAlreadyEnded);
  });

  test('an empty midday is skipped and ending the night this way is rejected', () {
    final content = testBundle(level: testLevel(dayPlan: const DayPlan()));
    var state = testState(phase: DayPhase.morning);
    final phases = <DayPhase>[];
    for (var step = 0; step < 2; step++) {
      state = (applyAction(state, const PlayerAction.phaseEnded(), content) as StepApplied).state;
      phases.add(state.phase);
    }
    expect(phases, [DayPhase.events, DayPhase.night]);
    final beyondNight = applyAction(state, const PlayerAction.phaseEnded(), content);
    expect((beyondNight as StepRejected).reason, StepRejection.actionNotAllowedInPhase);
  });

  test('midday is played when a follow up card is due then', () {
    final card = testCard('noon_visit').copyWith(phase: DayPhase.midday);
    final content = testBundle(
      cards: [card],
      level: testLevel(dayPlan: const DayPlan()),
    );
    final state = testState(phase: DayPhase.morning)
        .copyWith(scheduledFollowUps: [ScheduledFollowUp(eventId: card.id, dueDay: 1)]);
    final midday = applyAction(state, const PlayerAction.phaseEnded(), content) as StepApplied;
    expect(midday.state.phase, DayPhase.midday);
    expect(midday.state.pendingEventIds, [card.id]);
  });

  test('the run log starts every day with a day started entry', () {
    final content = _variedBundle();
    final start = startRun(content: content, levelId: testLevelId, seed: 8) as RunStarted;
    final playthrough = playUntilEnd(
      state: start.state,
      content: content,
      policy: firstChoicePolicy,
    );
    final days = [...start.logEntries, ...playthrough.logEntries].whereType<DayStarted>();
    expect(days.map((entry) => entry.dayNumber), [1, 2, 3, 4, 5]);
  });
}
