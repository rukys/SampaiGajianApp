import '../content/content_bundle.dart';
import '../content/content_ids.dart';
import '../content/day_phase.dart';
import '../content/level_definition.dart';
import '../rng/run_rng.dart';
import 'card_draw.dart';
import 'choice_resolution.dart';
import 'daily_action_rules.dart';
import 'day_cycle.dart';
import 'game_state.dart';
import 'personal_goal_rules.dart';
import 'player_action.dart';
import 'run_log_entry.dart';
import 'step_result.dart';

StepResult applyAction(GameState state, PlayerAction action, ContentBundle content) {
  if (state.hasEnded) {
    return const StepRejected(StepRejection.runAlreadyEnded);
  }
  final level = content.levelOrNull(state.levelId);
  if (level == null) {
    return const StepRejected(StepRejection.levelMissingFromContent);
  }
  return switch (action) {
    ChoiceSelected(:final choiceIndex) => _selectChoice(state, choiceIndex, content),
    DailyActionSelected(:final actionId) => _takeDailyAction(state, actionId, content, level),
    GoalSavingsWithdrawalRequested() => _withdrawGoalSavings(state),
    PhaseEnded() => _endPhase(state, content, level),
    DayEnded() => _endDay(state, content, level),
  };
}

GameState withoutUnknownPendingCards(GameState state, ContentBundle content) {
  return state.copyWith(
    pendingEventIds: [
      for (final eventId in state.pendingEventIds)
        if (content.eventCardOrNull(eventId) != null) eventId,
    ],
  );
}

StepResult _selectChoice(GameState state, int choiceIndex, ContentBundle content) {
  final eventId = state.currentEventIdOrNull;
  if (eventId == null) {
    return const StepRejected(StepRejection.noCardToChoose);
  }
  final card = content.eventCardOrNull(eventId);
  if (card == null) {
    return const StepRejected(StepRejection.currentCardMissingFromContent);
  }
  return resolveChoice(state: state, card: card, choiceIndex: choiceIndex, content: content);
}

StepResult _endPhase(GameState state, ContentBundle content, LevelDefinition level) {
  if (state.hasPendingCard) {
    return const StepRejected(StepRejection.cardsStillPending);
  }
  final nextPhase = state.phase.nextOrNull;
  if (nextPhase == null) {
    return const StepRejected(StepRejection.actionNotAllowedInPhase);
  }
  final rng = RunRng.fromState(state.rngState);
  final draw = enterPhase(state: state, phase: nextPhase, content: content, level: level, rng: rng);
  if (nextPhase != DayPhase.midday || draw.state.hasPendingCard) {
    return _appliedWithRng(draw, rng);
  }
  final eventsDraw = enterPhase(
    state: draw.state,
    phase: DayPhase.events,
    content: content,
    level: level,
    rng: rng,
  );
  return _appliedWithRng(
    PhaseDraw(state: eventsDraw.state, logEntries: [...draw.logEntries, ...eventsDraw.logEntries]),
    rng,
  );
}

StepResult _takeDailyAction(
  GameState state,
  DailyActionId actionId,
  ContentBundle content,
  LevelDefinition level,
) {
  if (state.hasPendingCard) {
    return const StepRejected(StepRejection.cardsStillPending);
  }
  final action = content.dailyActionOrNull(actionId);
  if (action == null) {
    return const StepRejected(StepRejection.dailyActionNotOffered);
  }
  return takeDailyAction(state: state, action: action, level: level, content: content);
}

StepResult _withdrawGoalSavings(GameState state) {
  if (state.hasPendingCard) {
    return const StepRejected(StepRejection.cardsStillPending);
  }
  if (state.goalSavingsRupiah == 0) {
    return const StepRejected(StepRejection.noGoalSavings);
  }
  final logEntries = <RunLogEntry>[];
  final withdrawnState = withdrawGoalSavings(state, logEntries);
  return StepApplied(state: withdrawnState, logEntries: logEntries);
}

StepResult _endDay(GameState state, ContentBundle content, LevelDefinition level) {
  if (state.hasPendingCard) {
    return const StepRejected(StepRejection.cardsStillPending);
  }
  if (state.phase != DayPhase.night) {
    return const StepRejected(StepRejection.actionNotAllowedInPhase);
  }
  final rng = RunRng.fromState(state.rngState);
  final draw = finishDay(state: state, content: content, level: level, rng: rng);
  return _appliedWithRng(draw, rng);
}

StepResult _appliedWithRng(PhaseDraw draw, RunRng rng) {
  return StepApplied(
    state: draw.state.copyWith(rngState: rng.state),
    logEntries: draw.logEntries,
  );
}
