import 'package:freezed_annotation/freezed_annotation.dart';

import 'city_price.dart';

part 'city.freezed.dart';
part 'city.g.dart';

@freezed
abstract class City with _$City {
  const factory City({
    required String id,
    required String name,
    @Default(<CityPrice>[]) List<CityPrice> prices,
  }) = _City;

  factory City.fromJson(Map<String, Object?> json) => _$CityFromJson(json);
}
