import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';

part 'scheduled_event.freezed.dart';
part 'scheduled_event.g.dart';

@freezed
abstract class ScheduledEvent with _$ScheduledEvent {
  const ScheduledEvent._();

  const factory ScheduledEvent({
    required EventId eventId,
    @Default(<EventId>[]) List<EventId> alternativeEventIds,
    required int minDay,
    required int maxDay,
  }) = _ScheduledEvent;

  factory ScheduledEvent.fromJson(Map<String, Object?> json) => _$ScheduledEventFromJson(json);

  List<EventId> get possibleEventIds => [eventId, ...alternativeEventIds];
}
