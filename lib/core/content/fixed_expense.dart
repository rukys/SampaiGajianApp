import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';
import 'event_category.dart';

part 'fixed_expense.freezed.dart';
part 'fixed_expense.g.dart';

@freezed
abstract class FixedExpense with _$FixedExpense {
  const factory FixedExpense({
    required String id,
    required String label,
    required EventCategory category,
    required int? amountRupiah,
    SourceId? amountSourceId,
  }) = _FixedExpense;

  factory FixedExpense.fromJson(Map<String, Object?> json) => _$FixedExpenseFromJson(json);
}
