import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';

part 'scheduled_event.freezed.dart';
part 'scheduled_event.g.dart';

@freezed
abstract class ScheduledEvent with _$ScheduledEvent {
  const factory ScheduledEvent({
    required EventId eventId,
    required int minDay,
    required int maxDay,
  }) = _ScheduledEvent;

  factory ScheduledEvent.fromJson(Map<String, Object?> json) => _$ScheduledEventFromJson(json);
}
