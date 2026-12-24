import 'package:freezed_annotation/freezed_annotation.dart';

import 'event_category.dart';

part 'card_slot.freezed.dart';
part 'card_slot.g.dart';

@freezed
abstract class CardSlot with _$CardSlot {
  const factory CardSlot({required EventCategory category, @Default(100) int chancePercent}) =
      _CardSlot;

  factory CardSlot.fromJson(Map<String, Object?> json) => _$CardSlotFromJson(json);
}
