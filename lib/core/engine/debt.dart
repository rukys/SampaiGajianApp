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
    @Default(1) int remainingInstallments,
    @Default(0) int installmentIntervalDays,
    @Default(false) bool hasMissedPayment,
  }) = _Debt;

  factory Debt.fromJson(Map<String, Object?> json) => _$DebtFromJson(json);

  int get outstandingRupiah => principalRupiah + interestRupiah + lateFeeRupiah;

  int get principalDueRupiah =>
      remainingInstallments > 1 ? principalRupiah ~/ remainingInstallments : principalRupiah;

  int get amountDueRupiah => principalDueRupiah + interestRupiah + lateFeeRupiah;

  bool get isLastInstallment => remainingInstallments <= 1;

  Debt afterInstallmentPaid() {
    return copyWith(
      principalRupiah: principalRupiah - principalDueRupiah,
      interestRupiah: 0,
      lateFeeRupiah: 0,
      dueDay: dueDay + installmentIntervalDays,
      remainingInstallments: remainingInstallments - 1,
      hasMissedPayment: false,
    );
  }

  bool isOverdueOn(int dayNumber) => dayNumber > dueDay;

  int daysOverdueOn(int dayNumber) => isOverdueOn(dayNumber) ? dayNumber - dueDay : 0;
}
