import '../../../core/content/content_bundle.dart';
import '../../../core/engine/game_state.dart';

typedef UpcomingPlan = ({int day, String note});

List<UpcomingPlan> upcomingPlans(GameState state, ContentBundle content) {
  final plans = [
    for (final followUp in state.scheduledFollowUps)
      if (content.eventCardOrNull(followUp.eventId)?.calendarNote case final note?
          when followUp.dueDay > state.dayNumber)
        (day: followUp.dueDay, note: note),
  ];
  return plans..sort((first, second) => first.day.compareTo(second.day));
}
