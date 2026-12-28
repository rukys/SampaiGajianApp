import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';
import 'temptation_type.dart';

part 'loan_product.freezed.dart';
part 'loan_product.g.dart';

@freezed
abstract class LoanProduct with _$LoanProduct {
  const LoanProduct._();

  const factory LoanProduct({
    required LoanProductId id,
    required TemptationType type,
    required String lenderName,
    required int principalRupiah,
    @Default(0) int upfrontFeeRupiah,
    required int? interestRatePerMillionPerDay,
    SourceId? interestRateSourceId,
    required int? lateFeeRatePerMillionPerDay,
    SourceId? lateFeeRateSourceId,
    required int tenorDays,
    @Default(1) int installmentCount,
    EventId? missedPaymentEventId,
  }) = _LoanProduct;

  factory LoanProduct.fromJson(Map<String, Object?> json) => _$LoanProductFromJson(json);

  int get installmentIntervalDays => tenorDays ~/ installmentCount;
}
