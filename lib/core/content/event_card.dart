import 'package:freezed_annotation/freezed_annotation.dart';

import 'choice.dart';
import 'content_ids.dart';
import 'day_phase.dart';
import 'event_category.dart';
import 'event_conditions.dart';

part 'event_card.freezed.dart';
part 'event_card.g.dart';

@freezed
abstract class EventCard with _$EventCard {
  const factory EventCard({
    required EventId id,
    required List<int> levels,
    required EventCategory category,
    required DayPhase phase,
    required int weight,
    @Default(EventConditions()) EventConditions conditions,
    @Default(false) bool followUpOnly,
    String? npcId,
    String? illustration,
    String? packId,
    String? calendarNote,
    required String title,
    required String text,
    required List<Choice> choices,
  }) = _EventCard;

  factory EventCard.fromJson(Map<String, Object?> json) => _$EventCardFromJson(json);
}
