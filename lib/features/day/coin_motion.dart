import '../../core/content/content_bundle.dart';
import '../../core/content/event_card.dart';
import '../../core/content/event_category.dart';
import '../../core/engine/run_log_entry.dart';
import 'advertised_temptation.dart';

bool hasCoinMotion(List<RunLogEntry> entries, ContentBundle content) {
  return !involvesTemptation(entries, content) &&
      entries.any((entry) => _movesMoney(entry, content));
}

bool _movesMoney(RunLogEntry entry, ContentBundle content) {
  return switch (entry) {
    ChoiceMade(:final eventId, :final moneyDeltaRupiah) =>
      moneyDeltaRupiah != 0 && content.eventCardOrNull(eventId) != null,
    RoutineFollowed(:final moneyDeltaRupiah) => moneyDeltaRupiah != 0,
    DailyActionTaken(:final moneyDeltaRupiah) => moneyDeltaRupiah != 0,
    GoalDeposited() || GoalSavingsWithdrawn() => true,
    _ => false,
  };
}

bool involvesTemptation(List<RunLogEntry> entries, ContentBundle content) {
  return entries.any((entry) {
    if (entry is LoanTaken || entry is BetSettled) {
      return true;
    }
    final card = entry is ChoiceMade ? content.eventCardOrNull(entry.eventId) : null;
    return card != null && _isTemptationCard(card, content);
  });
}

bool _isTemptationCard(EventCard card, ContentBundle content) {
  return card.category == EventCategory.temptation || isAdvertisedTemptation(card, content);
}
