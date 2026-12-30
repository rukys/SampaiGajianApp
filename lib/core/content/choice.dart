import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';
import 'daily_routine.dart';
import 'event_category.dart';
import 'follow_up.dart';
import 'stat_effects.dart';

part 'choice.freezed.dart';
part 'choice.g.dart';

@freezed
abstract class Choice with _$Choice {
  const factory Choice({
    required String label,
    @Default(StatEffects()) StatEffects effects,
    @Default(<String>[]) List<String> setFlags,
    @Default(<String>[]) List<String> clearFlags,
    FollowUp? followUp,
    LoanProductId? takeLoan,
    GamblingOfferId? placeBet,
    InvestmentSchemeId? investIn,
    DailyRoutine? setRoutine,
    EventCategory? spendingCategory,
  }) = _Choice;

  factory Choice.fromJson(Map<String, Object?> json) => _$ChoiceFromJson(json);
}
