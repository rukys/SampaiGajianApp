import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';

part 'follow_up.freezed.dart';
part 'follow_up.g.dart';

@freezed
abstract class FollowUp with _$FollowUp {
  const factory FollowUp({required EventId eventId, required int afterDays}) = _FollowUp;

  factory FollowUp.fromJson(Map<String, Object?> json) => _$FollowUpFromJson(json);
}
