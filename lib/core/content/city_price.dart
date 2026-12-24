import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';

part 'city_price.freezed.dart';
part 'city_price.g.dart';

@freezed
abstract class CityPrice with _$CityPrice {
  const factory CityPrice({
    required String id,
    required String label,
    required int? amountRupiah,
    required SourceId sourceId,
  }) = _CityPrice;

  factory CityPrice.fromJson(Map<String, Object?> json) => _$CityPriceFromJson(json);
}
