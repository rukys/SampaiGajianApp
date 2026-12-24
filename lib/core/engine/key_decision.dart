import '../content/content_ids.dart';
import 'run_outcome.dart';

class KeyDecision {
  const KeyDecision({
    required this.dayNumber,
    required this.eventId,
    required this.chosenIndex,
    required this.alternativeIndex,
    required this.actualOutcome,
    required this.alternativeOutcome,
    required this.impactScore,
  });

  final int dayNumber;
  final EventId eventId;
  final int chosenIndex;
  final int alternativeIndex;
  final RunOutcome actualOutcome;
  final RunOutcome alternativeOutcome;
  final int impactScore;
}
