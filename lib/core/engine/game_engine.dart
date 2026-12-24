import '../content/content_bundle.dart';
import '../content/day_phase.dart';
import '../content/level_definition.dart';
import '../rng/run_rng.dart';
import 'card_draw.dart';
import 'choice_resolution.dart';
import 'day_cycle.dart';
import 'game_state.dart';
import 'player_action.dart';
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
  return _appliedWithRng(draw, rng);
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
