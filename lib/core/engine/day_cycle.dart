import '../content/content_bundle.dart';
import '../content/day_phase.dart';
import '../content/level_definition.dart';
import '../rng/run_rng.dart';
import 'card_draw.dart';
import 'credit_score.dart';
import 'debt.dart';
import 'ending_evaluation.dart';
import 'game_state.dart';
import 'investment_ledger.dart';
import 'personal_goal_rules.dart';
import 'player_stats.dart';
import 'routine_rules.dart';
import 'run_log_entry.dart';
import 'scheduled_follow_up.dart';

const paydayNumber = 1;

PhaseDraw beginDay({
  required GameState state,
  required ContentBundle content,
  required LevelDefinition level,
  required RunRng rng,
}) {
  final dayStartEntries = <RunLogEntry>[RunLogEntry.dayStarted(dayNumber: state.dayNumber)];
  final moneyState = state.dayNumber == paydayNumber
      ? _receivePayday(state, level, dayStartEntries)
      : _accrueDebtCharges(state, dayStartEntries);
  final investmentState = withCollapsedInvestmentsRemoved(moneyState, dayStartEntries);
  final morningState = investmentState.copyWith(
    phase: DayPhase.morning,
    drawnTodayEventIds: const [],
    pendingEventIds: const [],
  );
  final draw = drawCardsForCurrentPhase(
    state: morningState,
    content: content,
    level: level,
    rng: rng,
  );
  return PhaseDraw(state: draw.state, logEntries: [...dayStartEntries, ...draw.logEntries]);
}

PhaseDraw enterPhase({
  required GameState state,
  required DayPhase phase,
  required ContentBundle content,
  required LevelDefinition level,
  required RunRng rng,
}) {
  final phaseEntries = <RunLogEntry>[];
  final departedState = state.phase == DayPhase.morning
      ? applyRoutines(state, level, phaseEntries)
      : state;
  final phaseState = phase == DayPhase.night
      ? _settleDueDebts(departedState.copyWith(phase: phase), content, phaseEntries)
      : departedState.copyWith(phase: phase);
  final draw = drawCardsForCurrentPhase(
    state: phaseState,
    content: content,
    level: level,
    rng: rng,
  );
  return PhaseDraw(state: draw.state, logEntries: [...phaseEntries, ...draw.logEntries]);
}

PhaseDraw finishDay({
  required GameState state,
  required ContentBundle content,
  required LevelDefinition level,
  required RunRng rng,
}) {
  final dayEndEntries = <RunLogEntry>[];
  final settledState = state.dayNumber >= level.daysPerRun
      ? returnGoalSavings(state, dayEndEntries)
      : state;
  final checkedState = _scheduleExhaustionIfNeeded(settledState, level, dayEndEntries);
  final ending = endingAtDayEndOrNull(
    state: checkedState,
    rules: content.endingRules,
    daysPerRun: level.daysPerRun,
  );
  if (ending != null) {
    return PhaseDraw(
      state: checkedState.copyWith(ending: ending),
      logEntries: [
        ...dayEndEntries,
        RunLogEntry.runEnded(dayNumber: checkedState.dayNumber, endingType: ending),
      ],
    );
  }
  final nextDay = beginDay(
    state: checkedState.copyWith(dayNumber: checkedState.dayNumber + 1),
    content: content,
    level: level,
    rng: rng,
  );
  return PhaseDraw(state: nextDay.state, logEntries: [...dayEndEntries, ...nextDay.logEntries]);
}

GameState _receivePayday(GameState state, LevelDefinition level, List<RunLogEntry> logEntries) {
  logEntries.add(
    RunLogEntry.salaryReceived(dayNumber: state.dayNumber, amountRupiah: state.salaryRupiah),
  );
  var moneyRupiah = state.stats.moneyRupiah + state.salaryRupiah;
  for (final expense in level.fixedExpenses) {
    final amountRupiah = expense.amountRupiah ?? 0;
    moneyRupiah -= amountRupiah;
    logEntries.add(
      RunLogEntry.fixedExpensePaid(
        dayNumber: state.dayNumber,
        expenseId: expense.id,
        category: expense.category,
        amountRupiah: amountRupiah,
      ),
    );
  }
  return state.copyWith(stats: state.stats.copyWith(moneyRupiah: moneyRupiah));
}

GameState _accrueDebtCharges(GameState state, List<RunLogEntry> logEntries) {
  final change = state.debtLedger.accrueChargesForDay(state.dayNumber);
  logEntries.addAll(change.logEntries);
  return state.copyWith(debtLedger: change.ledger);
}

GameState _settleDueDebts(GameState state, ContentBundle content, List<RunLogEntry> logEntries) {
  final change = state.debtLedger.settleDueDebts(
    dayNumber: state.dayNumber,
    availableMoneyRupiah: state.stats.moneyRupiah,
  );
  final paidStats = state.stats.copyWith(
    moneyRupiah: state.stats.moneyRupiah + change.moneyChangeRupiah,
  );
  final scoreChange = creditScoreAfterMissedPayments(
    stats: paidStats,
    rules: content.creditScoreRules,
    missedPaymentCount: change.newlyMissedDebts.length,
    dayNumber: state.dayNumber,
  );
  logEntries
    ..addAll(change.logEntries)
    ..addAll(scoreChange.logEntries);
  final settledState = state.copyWith(debtLedger: change.ledger, stats: scoreChange.stats);
  return _withMissedPaymentEvents(settledState, content, change.newlyMissedDebts, logEntries);
}

GameState _withMissedPaymentEvents(
  GameState state,
  ContentBundle content,
  List<Debt> missedDebts,
  List<RunLogEntry> logEntries,
) {
  final missedPaymentEventIds = {
    for (final debt in missedDebts)
      ?content.loanProductOrNull(debt.loanProductId)?.missedPaymentEventId,
  };
  for (final eventId in missedPaymentEventIds) {
    logEntries.add(
      RunLogEntry.forcedEventScheduled(
        dayNumber: state.dayNumber,
        eventId: eventId,
        dueDay: state.dayNumber,
      ),
    );
  }
  return state.copyWith(
    scheduledFollowUps: [
      ...state.scheduledFollowUps,
      for (final eventId in missedPaymentEventIds)
        ScheduledFollowUp(eventId: eventId, dueDay: state.dayNumber),
    ],
  );
}

GameState _scheduleExhaustionIfNeeded(
  GameState state,
  LevelDefinition level,
  List<RunLogEntry> logEntries,
) {
  final exhaustedEventId = level.exhaustedEventId;
  final nextDay = state.dayNumber + 1;
  final isAlreadyScheduled = state.scheduledFollowUps.any(
    (followUp) => followUp.eventId == exhaustedEventId && followUp.dueDay == nextDay,
  );
  if (exhaustedEventId == null || state.stats.energy > minStatValue || isAlreadyScheduled) {
    return state;
  }
  logEntries.add(
    RunLogEntry.forcedEventScheduled(
      dayNumber: state.dayNumber,
      eventId: exhaustedEventId,
      dueDay: nextDay,
    ),
  );
  return state.copyWith(
    scheduledFollowUps: [
      ...state.scheduledFollowUps,
      ScheduledFollowUp(eventId: exhaustedEventId, dueDay: nextDay),
    ],
  );
}
