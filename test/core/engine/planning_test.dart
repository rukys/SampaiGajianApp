import 'package:sampai_gajian/core/content/content_bundle.dart';
import 'package:sampai_gajian/core/content/content_ids.dart';
import 'package:sampai_gajian/core/content/daily_action.dart';
import 'package:sampai_gajian/core/content/daily_routine.dart';
import 'package:sampai_gajian/core/content/day_phase.dart';
import 'package:sampai_gajian/core/content/day_plan.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/level_definition.dart';
import 'package:sampai_gajian/core/content/personal_goal.dart';
import 'package:sampai_gajian/core/content/phase_plan.dart';
import 'package:sampai_gajian/core/content/scheduled_event.dart';
import 'package:sampai_gajian/core/content/stat_effects.dart';
import 'package:sampai_gajian/core/engine/auto_play.dart';
import 'package:sampai_gajian/core/engine/card_draw.dart';
import 'package:sampai_gajian/core/engine/debt_ledger.dart';
import 'package:sampai_gajian/core/engine/free_action_policy.dart';
import 'package:sampai_gajian/core/engine/game_engine.dart';
import 'package:sampai_gajian/core/engine/game_state.dart';
import 'package:sampai_gajian/core/engine/personal_goal_rules.dart';
import 'package:sampai_gajian/core/engine/player_action.dart';
import 'package:sampai_gajian/core/engine/player_stats.dart';
import 'package:sampai_gajian/core/engine/run_log_entry.dart';
import 'package:sampai_gajian/core/engine/run_report_builder.dart';
import 'package:sampai_gajian/core/engine/run_start.dart';
import 'package:sampai_gajian/core/engine/step_result.dart';
import 'package:test/test.dart';

import '../test_content.dart';

const _mealCostRupiah = 30000;
const _cheapMealCostRupiah = 12000;
const _depositRupiah = 50000;
const _goalPriceRupiah = 120000;
const _secondGoalPriceRupiah = 30000;
const _shiftPayRupiah = 40000;
const _saveId = DailyActionId('save');
const _cookId = DailyActionId('cook');
const _shiftId = DailyActionId('shift');
const _repayId = DailyActionId('repay');
const _meals = DailyRoutine(
  id: 'meals',
  category: EventCategory.food,
  label: 'Beli di warteg',
  effects: StatEffects(moneyRupiah: -_mealCostRupiah, energy: 5),
  effectsWhenBroke: StatEffects(energy: -12),
);
const _cheapMeals = DailyRoutine(
  id: 'meals',
  category: EventCategory.food,
  label: 'Masak sendiri',
  effects: StatEffects(moneyRupiah: -_cheapMealCostRupiah),
);
const _actions = [
  DailyAction(
    id: _saveId,
    levels: [testLevelNumber],
    category: EventCategory.other,
    label: 'Isi celengan',
    description: 'Sisihkan uang.',
    saveToGoalRupiah: _depositRupiah,
  ),
  DailyAction(
    id: _cookId,
    levels: [testLevelNumber],
    category: EventCategory.food,
    label: 'Masak untuk besok',
    description: 'Besok tidak keluar uang makan.',
    coversRoutineTomorrow: 'meals',
  ),
  DailyAction(
    id: _shiftId,
    levels: [testLevelNumber],
    category: EventCategory.work,
    label: 'Jaga warung',
    description: 'Dapat uang.',
    effects: StatEffects(moneyRupiah: _shiftPayRupiah, energy: -10),
  ),
  DailyAction(
    id: _repayId,
    levels: [testLevelNumber],
    category: EventCategory.debt,
    label: 'Bayar lebih awal',
    description: 'Bunga berhenti.',
    repaysDebtEarly: true,
  ),
];
const _goal = PersonalGoal(
  level: testLevelNumber,
  category: EventCategory.shopping,
  title: 'Sepatu',
  reason: 'Sepatu lama bolong.',
  reachedText: 'Sepatunya terbeli.',
  missedText: 'Belum terbeli.',
  priceRupiah: _goalPriceRupiah,
  reward: StatEffects(mood: 10),
);
const _secondGoal = PersonalGoal(
  level: testLevelNumber,
  category: EventCategory.shopping,
  title: 'Topi',
  reason: 'Topi lama robek.',
  reachedText: 'Topinya terbeli.',
  missedText: 'Belum terbeli.',
  priceRupiah: _secondGoalPriceRupiah,
  reward: StatEffects(mood: 5),
);

LevelDefinition _level({
  List<ScheduledEvent> scheduledEvents = const [],
  DayPlan dayPlan = const DayPlan(),
}) {
  return testLevel(dayPlan: dayPlan)
      .copyWith(startingRoutines: const [_meals], scheduledEvents: scheduledEvents);
}

ContentBundle _bundle({LevelDefinition? level, List<PersonalGoal> personalGoals = const [_goal]}) {
  final base = testBundle(level: level ?? _level(), cards: [testCard('lunch')]);
  return ContentBundle(
    levels: base.levels,
    eventCards: base.eventCards,
    endingRules: base.endingRules,
    endings: base.endings,
    creditScoreRules: base.creditScoreRules,
    loanProducts: base.loanProducts,
    gamblingRules: base.gamblingRules,
    investmentSchemes: base.investmentSchemes,
    sources: base.sources,
    dailyActions: _actions,
    personalGoals: personalGoals,
  );
}

StepApplied _applied(GameState state, PlayerAction action, ContentBundle content) {
  return switch (applyAction(state, action, content)) {
    final StepApplied step => step,
    StepRejected(:final reason) => throw StateError('rejected: ${reason.name}'),
  };
}

StepRejection? _rejectionOf(GameState state, PlayerAction action, ContentBundle content) {
  return switch (applyAction(state, action, content)) {
    StepApplied() => null,
    StepRejected(:final reason) => reason,
  };
}

PlayerAction _take(DailyActionId actionId) => PlayerAction.dailyActionSelected(actionId: actionId);

void main() {
  final morning = testState(phase: DayPhase.morning);
  final startingMoneyRupiah = morning.stats.moneyRupiah;

  group('daily routines', () {
    test('are paid once when the morning ends', () {
      final step = _applied(morning, const PlayerAction.phaseEnded(), _bundle());
      expect(step.state.stats.moneyRupiah, startingMoneyRupiah - _mealCostRupiah);
      expect(step.logEntries.whereType<RoutineFollowed>().single.isBroke, isFalse);
    });

    test('follow the plan the player picked last', () {
      final changed = morning.copyWith(routines: const [_cheapMeals]);
      final step = _applied(changed, const PlayerAction.phaseEnded(), _bundle());
      expect(step.state.stats.moneyRupiah, startingMoneyRupiah - _cheapMealCostRupiah);
    });

    test('cost energy instead of money when the wallet is empty', () {
      final broke = morning.copyWith(
        stats: const PlayerStats(moneyRupiah: 1000, energy: 50, mood: 50, relationships: 50),
      );
      final step = _applied(broke, const PlayerAction.phaseEnded(), _bundle());
      expect(step.state.stats.moneyRupiah, 1000);
      expect(step.state.stats.energy, 38);
      expect(step.logEntries.whereType<RoutineFollowed>().single.isBroke, isTrue);
    });

    test('are free on the day after cooking ahead', () {
      final cooked = _applied(morning, _take(_cookId), _bundle()).state;
      final tomorrow = cooked.copyWith(dayNumber: morning.dayNumber + 1);
      final step = _applied(tomorrow, const PlayerAction.phaseEnded(), _bundle());
      expect(step.state.stats.moneyRupiah, startingMoneyRupiah);
      expect(step.logEntries.whereType<RoutineFollowed>().single.isCovered, isTrue);
    });
  });

  test('an empty midday goes straight to the afternoon events', () {
    final step = _applied(morning, const PlayerAction.phaseEnded(), _bundle());
    expect(step.state.phase, DayPhase.events);
  });

  group('the daily action', () {
    test('changes the stats and can be used once a day', () {
      final step = _applied(morning, _take(_shiftId), _bundle());
      expect(step.state.stats.moneyRupiah, startingMoneyRupiah + _shiftPayRupiah);
      expect(step.state.stats.energy, 40);
      expect(
        _rejectionOf(step.state, _take(_cookId), _bundle()),
        StepRejection.dailyActionAlreadyUsed,
      );
      final tomorrow = step.state.copyWith(dayNumber: morning.dayNumber + 1);
      expect(_rejectionOf(tomorrow, _take(_cookId), _bundle()), isNull);
    });

    test('waits until the open card is answered', () {
      final withCard = morning.copyWith(pendingEventIds: const [EventId('lunch')]);
      expect(_rejectionOf(withCard, _take(_shiftId), _bundle()), StepRejection.cardsStillPending);
    });

    test('repays a debt early and stops its interest', () {
      expect(
        _rejectionOf(morning, _take(_repayId), _bundle()),
        StepRejection.dailyActionNotOffered,
      );
      final ledger = const DebtLedger()
          .takeLoan(
            product: testLoanProduct(),
            dayNumber: 1,
            ratePerMillionPerDay: testLoanRatePerMillionPerDay,
            lateFeeRatePerMillionPerDay: testLateFeeRatePerMillionPerDay,
          )
          .ledger;
      final indebted = morning.copyWith(
        debtLedger: ledger,
        stats: morning.stats.copyWith(moneyRupiah: 2 * testLoanPrincipalRupiah),
      );
      final step = _applied(indebted, _take(_repayId), _bundle());
      expect(step.state.debtLedger.hasDebts, isFalse);
      expect(step.state.stats.moneyRupiah, testLoanPrincipalRupiah);
      expect(step.logEntries.whereType<DebtRepaid>(), hasLength(1));
    });
  });

  group('the personal goal', () {
    GameState savedFor(int days) {
      var state = morning;
      for (var day = 0; day < days; day++) {
        state = _applied(
          state.copyWith(dayNumber: morning.dayNumber + day),
          _take(_saveId),
          _bundle(),
        ).state;
      }
      return state;
    }

    test('keeps the savings out of the wallet', () {
      final state = savedFor(1);
      expect(state.goalSavingsRupiah, _depositRupiah);
      expect(state.stats.moneyRupiah, startingMoneyRupiah - _depositRupiah);
    });

    test('takes only the missing part and gives the reward when it is complete', () {
      final state = savedFor(3);
      expect(state.hasReachedGoal, isTrue);
      expect(state.goalSavingsRupiah, 0);
      expect(state.stats.moneyRupiah, startingMoneyRupiah - _goalPriceRupiah);
      expect(state.stats.mood, 60);
      expect(
        _rejectionOf(state.copyWith(dayNumber: state.dayNumber + 1), _take(_saveId), _bundle()),
        StepRejection.dailyActionNotOffered,
      );
    });

    test('opens the second goal after the first one is reached', () {
      final content = _bundle(personalGoals: const [_goal, _secondGoal]);
      final state = savedFor(3);
      expect(reachedGoals(state, _level(), content), [_goal]);
      expect(activeGoalOrNull(state, _level(), content), _secondGoal);

      final saved = _applied(
        state.copyWith(dayNumber: state.dayNumber + 1),
        _take(_saveId),
        content,
      ).state;
      expect(saved.reachedGoalCount, 2);
      expect(saved.stats.moneyRupiah, state.stats.moneyRupiah - _secondGoalPriceRupiah);
      expect(activeGoalOrNull(saved, _level(), content), isNull);
    });

    test('lets the player take the savings back', () {
      const withdrawal = PlayerAction.goalSavingsWithdrawalRequested();
      final state = _applied(savedFor(1), withdrawal, _bundle()).state;
      expect(state.goalSavingsRupiah, 0);
      expect(state.stats.moneyRupiah, startingMoneyRupiah);
      expect(_rejectionOf(state, withdrawal, _bundle()), StepRejection.noGoalSavings);
    });

    test('returns unfinished savings on the last day', () {
      final level = _level();
      final lastNight = savedFor(1).copyWith(dayNumber: level.daysPerRun, phase: DayPhase.night);
      final step = _applied(lastNight, const PlayerAction.dayEnded(), _bundle(level: level));
      expect(step.state.hasEnded, isTrue);
      expect(step.state.goalSavingsRupiah, 0);
      expect(step.logEntries.whereType<GoalSavingsReturned>().single.amountRupiah, _depositRupiah);
    });
  });

  test('scheduled events land inside their day range and repeat for the same seed', () {
    final level = _level(
      scheduledEvents: const [ScheduledEvent(eventId: EventId('lunch'), minDay: 2, maxDay: 3)],
    );
    final content = _bundle(level: level);
    int dueDayFor(int seed) {
      final start = startRun(content: content, levelId: testLevelId, seed: seed) as RunStarted;
      return start.state.scheduledFollowUps.single.dueDay;
    }

    final dueDays = [for (var seed = 1; seed <= 20; seed++) dueDayFor(seed)];
    expect(dueDays, everyElement(inInclusiveRange(2, 3)));
    expect(dueDays.toSet(), {2, 3});
    expect([for (var seed = 1; seed <= 20; seed++) dueDayFor(seed)], dueDays);
  });

  test('a scheduled event picks one of its alternatives and repeats for the same seed', () {
    final content = _bundle(
      level: _level(
        scheduledEvents: const [
          ScheduledEvent(
            eventId: EventId('lunch'),
            alternativeEventIds: [EventId('dinner'), EventId('supper')],
            minDay: 2,
            maxDay: 3,
          ),
        ],
      ),
    );
    EventId pickedFor(int seed) {
      final start = startRun(content: content, levelId: testLevelId, seed: seed) as RunStarted;
      return start.state.scheduledFollowUps.single.eventId;
    }

    final pickedIds = [for (var seed = 1; seed <= 30; seed++) pickedFor(seed)];
    expect(pickedIds.toSet(), hasLength(3));
    expect([for (var seed = 1; seed <= 30; seed++) pickedFor(seed)], pickedIds);
  });

  test('a card the player has not seen weighs more than a repeated one', () {
    final card = testCard('lunch', weight: 2);
    final seen = morning.copyWith(occurrencesByEventId: const {'lunch': 1});
    expect(drawWeightOf(card, morning, _bundle()), 2 * unseenCardWeightFactor);
    expect(drawWeightOf(card, seen, _bundle()), 2);
  });

  test('the report replays the daily actions and gives the same result', () {
    final level = _level(
      dayPlan: const DayPlan(events: PhasePlan(minRandomCards: 1, maxRandomCards: 1)),
    );
    final content = _bundle(level: level);
    final start = startRun(content: content, levelId: testLevelId, seed: 3) as RunStarted;
    final played = playUntilEnd(
      state: start.state,
      content: content,
      policy: firstChoicePolicy,
      freeActionPolicy: (state) =>
          state.lastDailyActionDay == state.dayNumber ? null : _take(_saveId),
    );
    expect(played.logEntries.whereType<DailyActionTaken>(), hasLength(level.daysPerRun));
    final report = reportForRun(
      content: content,
      levelId: testLevelId,
      seed: 3,
      choiceIndices: choiceIndicesFrom(played.logEntries),
      freeActions: recordedFreeActionsFrom(played.logEntries),
    );
    expect(report?.outcome.finalMoneyRupiah, played.finalState.stats.moneyRupiah);
    expect(
      report?.spendingRupiahByCategory[EventCategory.food],
      _mealCostRupiah * level.daysPerRun,
    );
  });

  test('a save from before the planning update still loads', () {
    final json = morning.toJson()
      ..remove('routines')
      ..remove('covered_day_by_routine_id')
      ..remove('last_daily_action_day')
      ..remove('uses_by_daily_action_id')
      ..remove('goal_savings_rupiah')
      ..remove('reached_goal_count');
    expect(GameState.fromJson(json), morning);
  });
}
