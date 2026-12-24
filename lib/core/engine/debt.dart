import 'package:freezed_annotation/freezed_annotation.dart';

import '../content/content_ids.dart';
import '../content/temptation_type.dart';

part 'debt.freezed.dart';
part 'debt.g.dart';

@freezed
abstract class Debt with _$Debt {
  const Debt._();

  const factory Debt({
    required int debtNumber,
    required LoanProductId loanProductId,
    required TemptationType type,
    required String lenderName,
    required int principalRupiah,
    @Default(0) int interestRupiah,
    @Default(0) int lateFeeRupiah,
    required int ratePerMillionPerDay,
    required int lateFeeRatePerMillionPerDay,
    required int takenDay,
    required int dueDay,
    @Default(false) bool hasMissedPayment,
  }) = _Debt;

  factory Debt.fromJson(Map<String, Object?> json) => _$DebtFromJson(json);

  int get outstandingRupiah => principalRupiah + interestRupiah + lateFeeRupiah;

  bool isOverdueOn(int dayNumber) => dayNumber > dueDay;

  int daysOverdueOn(int dayNumber) => isOverdueOn(dayNumber) ? dayNumber - dueDay : 0;
}
