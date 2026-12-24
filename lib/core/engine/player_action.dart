import 'package:freezed_annotation/freezed_annotation.dart';

part 'player_action.freezed.dart';
part 'player_action.g.dart';

@Freezed(unionKey: 'type')
sealed class PlayerAction with _$PlayerAction {
  const factory PlayerAction.choiceSelected({required int choiceIndex}) = ChoiceSelected;

  const factory PlayerAction.phaseEnded() = PhaseEnded;

  const factory PlayerAction.dayEnded() = DayEnded;

  factory PlayerAction.fromJson(Map<String, Object?> json) => _$PlayerActionFromJson(json);
}
