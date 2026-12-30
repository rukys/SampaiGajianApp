import '../content/choice.dart';
import '../content/content_bundle.dart';
import '../content/day_phase.dart';
import '../content/event_card.dart';
import 'choice_affordability.dart';
import 'free_action_policy.dart';
import 'game_engine.dart';
import 'game_state.dart';
import 'player_action.dart';
import 'run_log_entry.dart';
import 'step_result.dart';

typedef ChoicePolicy = int Function(GameState state, EventCard card);

const _maxStepsPerDay = 500;

class Playthrough {
  const Playthrough({
    required this.finalState,
    required this.logEntries,
    required this.statesBeforeChoices,
    this.rejection,
  });

  final GameState finalState;
  final List<RunLogEntry> logEntries;
  final List<GameState> statesBeforeChoices;
  final StepRejection? rejection;
}

Playthrough playUntilEnd({
  required GameState state,
  required ContentBundle content,
  required ChoicePolicy policy,
  FreeActionPolicy freeActionPolicy = noFreeAction,
}) {
  final daysPerRun = content.levelOrNull(state.levelId)?.daysPerRun ?? 0;
  final maxSteps = (daysPerRun + 1) * _maxStepsPerDay;
  final logEntries = <RunLogEntry>[];
  final statesBeforeChoices = <GameState>[];
  var currentState = withoutUnknownPendingCards(state, content);
  for (var stepIndex = 0; stepIndex < maxSteps && !currentState.hasEnded; stepIndex++) {
    final freeAction = currentState.hasPendingCard ? null : freeActionPolicy(currentState);
    if (freeAction != null) {
      if (applyAction(currentState, freeAction, content) case StepApplied(
        :final state,
        logEntries: final stepEntries,
      )) {
        currentState = state;
        logEntries.addAll(stepEntries);
      }
      continue;
    }
    final action = _nextAction(currentState, content, policy);
    if (action is ChoiceSelected) {
      statesBeforeChoices.add(currentState);
    }
    final result = applyAction(currentState, action, content);
    switch (result) {
      case StepApplied(:final state, logEntries: final stepEntries):
        currentState = withoutUnknownPendingCards(state, content);
        logEntries.addAll(stepEntries);
      case StepRejected(:final reason):
        return Playthrough(
          finalState: currentState,
          logEntries: logEntries,
          statesBeforeChoices: statesBeforeChoices,
          rejection: reason,
        );
    }
  }
  return Playthrough(
    finalState: currentState,
    logEntries: logEntries,
    statesBeforeChoices: statesBeforeChoices,
  );
}

PlayerAction _nextAction(GameState state, ContentBundle content, ChoicePolicy policy) {
  final eventId = state.currentEventIdOrNull;
  final card = eventId == null ? null : content.eventCardOrNull(eventId);
  if (card != null) {
    final preferredIndex = policy(state, card);
    return PlayerAction.choiceSelected(
      choiceIndex: _affordableChoiceIndex(state, card, preferredIndex, content),
    );
  }
  if (state.phase == DayPhase.night) {
    return const PlayerAction.dayEnded();
  }
  return const PlayerAction.phaseEnded();
}

int _affordableChoiceIndex(
  GameState state,
  EventCard card,
  int preferredIndex,
  ContentBundle content,
) {
  bool isAffordable(int index) => canAffordChoice(
    choice: card.choices[index],
    moneyRupiah: state.stats.moneyRupiah,
    content: content,
  );
  if (preferredIndex < 0 || preferredIndex >= card.choices.length || isAffordable(preferredIndex)) {
    return preferredIndex;
  }
  for (var index = 0; index < card.choices.length; index++) {
    if (isAffordable(index)) {
      return index;
    }
  }
  return preferredIndex;
}

ChoicePolicy recordedChoicePolicy(List<int> choiceIndices, {required ChoicePolicy fallback}) {
  var nextChoicePosition = 0;
  return (state, card) {
    if (nextChoicePosition < choiceIndices.length) {
      return choiceIndices[nextChoicePosition++];
    }
    return fallback(state, card);
  };
}

int firstChoicePolicy(GameState state, EventCard card) => 0;

int firstSafeChoicePolicy(GameState state, EventCard card) {
  final safeIndex = card.choices.indexWhere((choice) => !isRiskyChoice(choice));
  return safeIndex >= 0 ? safeIndex : 0;
}

bool isRiskyChoice(Choice choice) {
  return choice.takeLoan != null || choice.placeBet != null || choice.investIn != null;
}
