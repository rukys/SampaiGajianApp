import '../../core/content/content_bundle.dart';
import '../../core/engine/run_log_entry.dart';

enum CardExit { left, up, right }

CardExit cardExitFor(List<RunLogEntry> lastStepEntries, ContentBundle content) {
  final choice = lastStepEntries.whereType<ChoiceMade>().firstOrNull;
  if (choice == null) {
    return CardExit.up;
  }
  final choiceCount = content.eventCardOrNull(choice.eventId)?.choices.length ?? 0;
  if (choice.choiceIndex == 0) {
    return CardExit.left;
  }
  return choice.choiceIndex == choiceCount - 1 ? CardExit.right : CardExit.up;
}
