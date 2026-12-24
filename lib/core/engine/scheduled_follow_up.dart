import 'package:freezed_annotation/freezed_annotation.dart';

import '../content/content_ids.dart';

part 'scheduled_follow_up.freezed.dart';
part 'scheduled_follow_up.g.dart';

@freezed
abstract class ScheduledFollowUp with _$ScheduledFollowUp {
  const factory ScheduledFollowUp({required EventId eventId, required int dueDay}) =
      _ScheduledFollowUp;

  factory ScheduledFollowUp.fromJson(Map<String, Object?> json) =>
      _$ScheduledFollowUpFromJson(json);
}
