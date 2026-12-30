import '../content/card_slot.dart';
import '../content/content_bundle.dart';
import '../content/content_ids.dart';
import '../content/event_card.dart';
import '../content/event_category.dart';
import '../content/level_definition.dart';
import '../rng/run_rng.dart';
import 'card_eligibility.dart';
import 'game_state.dart';
import 'run_log_entry.dart';
import 'scheduled_follow_up.dart';

const unseenCardWeightFactor = 3;

class PhaseDraw {
  const PhaseDraw({required this.state, required this.logEntries});

  final GameState state;
  final List<RunLogEntry> logEntries;
}

PhaseDraw drawCardsForCurrentPhase({
  required GameState state,
  required ContentBundle content,
  required LevelDefinition level,
  required RunRng rng,
}) {
  var drawingState = _queueDueFollowUps(state, content);
  final plan = level.dayPlan.planFor(state.phase);
  for (final slot in plan.slots) {
    drawingState = _drawSlotCard(drawingState, content, level, slot, rng);
  }
  final randomCardCount = rng.nextIntInRange(min: plan.minRandomCards, max: plan.maxRandomCards);
  for (var drawIndex = 0; drawIndex < randomCardCount; drawIndex++) {
    final candidates = _drawableCards(drawingState, content, level).toList();
    drawingState = _queueWeightedPick(drawingState, content, candidates, rng);
  }
  return _withDrawnCardsRecorded(state, drawingState);
}

GameState _queueDueFollowUps(GameState state, ContentBundle content) {
  final dueEventIds = <EventId>[];
  final remainingFollowUps = <ScheduledFollowUp>[];
  for (final followUp in state.scheduledFollowUps) {
    final card = content.eventCardOrNull(followUp.eventId);
    final isDueNow = followUp.dueDay <= state.dayNumber && card?.phase == state.phase;
    if (card == null && followUp.dueDay <= state.dayNumber) {
      continue;
    }
    if (isDueNow) {
      dueEventIds.add(followUp.eventId);
    } else {
      remainingFollowUps.add(followUp);
    }
  }
  return state.copyWith(
    scheduledFollowUps: remainingFollowUps,
    pendingEventIds: [...state.pendingEventIds, ...dueEventIds],
  );
}

GameState _drawSlotCard(
  GameState state,
  ContentBundle content,
  LevelDefinition level,
  CardSlot slot,
  RunRng rng,
) {
  if (!rng.rollPercent(slot.chancePercent)) {
    return state;
  }
  final candidates = _drawableCards(
    state,
    content,
    level,
  ).where((card) => card.category == slot.category).toList();
  return _queueWeightedPick(state, content, candidates, rng);
}

Iterable<EventCard> _drawableCards(GameState state, ContentBundle content, LevelDefinition level) {
  return content.eventCards.where((card) => isCardDrawable(card, state, level));
}

int drawWeightOf(EventCard card, GameState state, ContentBundle content) {
  final noveltyFactor = state.occurrencesOf(card.id) == 0 ? unseenCardWeightFactor : 1;
  return _baseWeightOf(card, state, content) * noveltyFactor;
}

int _baseWeightOf(EventCard card, GameState state, ContentBundle content) {
  final addictionPointsPerExtraWeight = content.gamblingRules.addictionPointsPerExtraWeight;
  if (card.category != EventCategory.gambling || addictionPointsPerExtraWeight == null) {
    return card.weight;
  }
  return card.weight + state.stats.gamblingAddiction ~/ addictionPointsPerExtraWeight;
}

GameState _queueWeightedPick(
  GameState state,
  ContentBundle content,
  List<EventCard> candidates,
  RunRng rng,
) {
  final weights = [for (final card in candidates) drawWeightOf(card, state, content)];
  final totalWeight = weights.fold<int>(0, (total, weight) => total + weight);
  if (totalWeight == 0) {
    return state;
  }
  var remainingRoll = rng.nextIntBelow(totalWeight);
  for (final (index, card) in candidates.indexed) {
    if (remainingRoll < weights[index]) {
      return state.copyWith(pendingEventIds: [...state.pendingEventIds, card.id]);
    }
    remainingRoll -= weights[index];
  }
  return state;
}

PhaseDraw _withDrawnCardsRecorded(GameState stateBeforeDraw, GameState stateAfterDraw) {
  final newEventIds = stateAfterDraw.pendingEventIds.skip(stateBeforeDraw.pendingEventIds.length);
  final occurrences = Map<String, int>.of(stateAfterDraw.occurrencesByEventId);
  for (final eventId in newEventIds) {
    occurrences[eventId.value] = (occurrences[eventId.value] ?? 0) + 1;
  }
  final recordedState = stateAfterDraw.copyWith(
    occurrencesByEventId: occurrences,
    drawnTodayEventIds: [...stateAfterDraw.drawnTodayEventIds, ...newEventIds],
  );
  return PhaseDraw(
    state: recordedState,
    logEntries: [
      for (final eventId in newEventIds)
        RunLogEntry.cardDrawn(
          dayNumber: recordedState.dayNumber,
          phase: recordedState.phase,
          eventId: eventId,
        ),
    ],
  );
}
