import 'package:freezed_annotation/freezed_annotation.dart';

import 'card_slot.dart';

part 'phase_plan.freezed.dart';
part 'phase_plan.g.dart';

@freezed
abstract class PhasePlan with _$PhasePlan {
  const factory PhasePlan({
    @Default(<CardSlot>[]) List<CardSlot> slots,
    @Default(0) int minRandomCards,
    @Default(0) int maxRandomCards,
  }) = _PhasePlan;

  factory PhasePlan.fromJson(Map<String, Object?> json) => _$PhasePlanFromJson(json);
}
