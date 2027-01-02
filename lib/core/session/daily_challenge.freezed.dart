// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_challenge.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChallengeDate {

 int get year; int get month; int get day;
/// Create a copy of ChallengeDate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChallengeDateCopyWith<ChallengeDate> get copyWith => _$ChallengeDateCopyWithImpl<ChallengeDate>(this as ChallengeDate, _$identity);

  /// Serializes this ChallengeDate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChallengeDate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChallengeDate&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.day, _this.day) || other.day == _this.day));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChallengeDate;
  return Object.hash(runtimeType,_this.year,_this.month,_this.day);
}

@override
String toString() {
  final _this = this as ChallengeDate;
  return 'ChallengeDate(year: ${_this.year}, month: ${_this.month}, day: ${_this.day})';
}


}

/// @nodoc
abstract mixin class $ChallengeDateCopyWith<$Res>  {
  factory $ChallengeDateCopyWith(ChallengeDate value, $Res Function(ChallengeDate) _then) = _$ChallengeDateCopyWithImpl;
@useResult
$Res call({
 int year, int month, int day
});




}
/// @nodoc
class _$ChallengeDateCopyWithImpl<$Res>
    implements $ChallengeDateCopyWith<$Res> {
  _$ChallengeDateCopyWithImpl(this._self, this._then);

  final ChallengeDate _self;
  final $Res Function(ChallengeDate) _then;

/// Create a copy of ChallengeDate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,Object? day = null,}) {
  return _then(ChallengeDate(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChallengeDate].
extension ChallengeDatePatterns on ChallengeDate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChallengeDate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChallengeDate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChallengeDate value)  $default,){
final _that = this;
switch (_that) {
case _ChallengeDate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChallengeDate value)?  $default,){
final _that = this;
switch (_that) {
case _ChallengeDate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month,  int day)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChallengeDate() when $default != null:
return $default(_that.year,_that.month,_that.day);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month,  int day)  $default,) {final _that = this;
switch (_that) {
case _ChallengeDate():
return $default(_that.year,_that.month,_that.day);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month,  int day)?  $default,) {final _that = this;
switch (_that) {
case _ChallengeDate() when $default != null:
return $default(_that.year,_that.month,_that.day);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChallengeDate extends ChallengeDate {
  const _ChallengeDate({required this.year, required this.month, required this.day}): super._();
  factory _ChallengeDate.fromJson(Map<String, dynamic> json) => _$ChallengeDateFromJson(json);

@override final  int year;
@override final  int month;
@override final  int day;

/// Create a copy of ChallengeDate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChallengeDateCopyWith<_ChallengeDate> get copyWith => __$ChallengeDateCopyWithImpl<_ChallengeDate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChallengeDateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChallengeDate&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.day, day) || other.day == day));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,year,month,day);
}

@override
String toString() {
    return 'ChallengeDate(year: $year, month: $month, day: $day)';
}


}

/// @nodoc
abstract mixin class _$ChallengeDateCopyWith<$Res> implements $ChallengeDateCopyWith<$Res> {
  factory _$ChallengeDateCopyWith(_ChallengeDate value, $Res Function(_ChallengeDate) _then) = __$ChallengeDateCopyWithImpl;
@override @useResult
$Res call({
 int year, int month, int day
});




}
/// @nodoc
class __$ChallengeDateCopyWithImpl<$Res>
    implements _$ChallengeDateCopyWith<$Res> {
  __$ChallengeDateCopyWithImpl(this._self, this._then);

  final _ChallengeDate _self;
  final $Res Function(_ChallengeDate) _then;

/// Create a copy of ChallengeDate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,Object? day = null,}) {
  return _then(_ChallengeDate(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DailyChallengeResult {

 ChallengeDate get date; String get levelId; int get stars; int get finalMoneyRupiah; int get outstandingDebtRupiah;
/// Create a copy of DailyChallengeResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyChallengeResultCopyWith<DailyChallengeResult> get copyWith => _$DailyChallengeResultCopyWithImpl<DailyChallengeResult>(this as DailyChallengeResult, _$identity);

  /// Serializes this DailyChallengeResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DailyChallengeResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyChallengeResult&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.levelId, _this.levelId) || other.levelId == _this.levelId)&&(identical(other.stars, _this.stars) || other.stars == _this.stars)&&(identical(other.finalMoneyRupiah, _this.finalMoneyRupiah) || other.finalMoneyRupiah == _this.finalMoneyRupiah)&&(identical(other.outstandingDebtRupiah, _this.outstandingDebtRupiah) || other.outstandingDebtRupiah == _this.outstandingDebtRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyChallengeResult;
  return Object.hash(runtimeType,_this.date,_this.levelId,_this.stars,_this.finalMoneyRupiah,_this.outstandingDebtRupiah);
}

@override
String toString() {
  final _this = this as DailyChallengeResult;
  return 'DailyChallengeResult(date: ${_this.date}, levelId: ${_this.levelId}, stars: ${_this.stars}, finalMoneyRupiah: ${_this.finalMoneyRupiah}, outstandingDebtRupiah: ${_this.outstandingDebtRupiah})';
}


}

/// @nodoc
abstract mixin class $DailyChallengeResultCopyWith<$Res>  {
  factory $DailyChallengeResultCopyWith(DailyChallengeResult value, $Res Function(DailyChallengeResult) _then) = _$DailyChallengeResultCopyWithImpl;
@useResult
$Res call({
 ChallengeDate date, String levelId, int stars, int finalMoneyRupiah, int outstandingDebtRupiah
});


$ChallengeDateCopyWith<$Res> get date;

}
/// @nodoc
class _$DailyChallengeResultCopyWithImpl<$Res>
    implements $DailyChallengeResultCopyWith<$Res> {
  _$DailyChallengeResultCopyWithImpl(this._self, this._then);

  final DailyChallengeResult _self;
  final $Res Function(DailyChallengeResult) _then;

/// Create a copy of DailyChallengeResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? levelId = null,Object? stars = null,Object? finalMoneyRupiah = null,Object? outstandingDebtRupiah = null,}) {
  return _then(DailyChallengeResult(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as ChallengeDate,levelId: null == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,finalMoneyRupiah: null == finalMoneyRupiah ? _self.finalMoneyRupiah : finalMoneyRupiah // ignore: cast_nullable_to_non_nullable
as int,outstandingDebtRupiah: null == outstandingDebtRupiah ? _self.outstandingDebtRupiah : outstandingDebtRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of DailyChallengeResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChallengeDateCopyWith<$Res> get date {
  
  return $ChallengeDateCopyWith<$Res>(_self.date, (value) {
    return _then(_self.copyWith(date: value));
  });
}
}


/// Adds pattern-matching-related methods to [DailyChallengeResult].
extension DailyChallengeResultPatterns on DailyChallengeResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyChallengeResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyChallengeResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyChallengeResult value)  $default,){
final _that = this;
switch (_that) {
case _DailyChallengeResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyChallengeResult value)?  $default,){
final _that = this;
switch (_that) {
case _DailyChallengeResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChallengeDate date,  String levelId,  int stars,  int finalMoneyRupiah,  int outstandingDebtRupiah)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyChallengeResult() when $default != null:
return $default(_that.date,_that.levelId,_that.stars,_that.finalMoneyRupiah,_that.outstandingDebtRupiah);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChallengeDate date,  String levelId,  int stars,  int finalMoneyRupiah,  int outstandingDebtRupiah)  $default,) {final _that = this;
switch (_that) {
case _DailyChallengeResult():
return $default(_that.date,_that.levelId,_that.stars,_that.finalMoneyRupiah,_that.outstandingDebtRupiah);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChallengeDate date,  String levelId,  int stars,  int finalMoneyRupiah,  int outstandingDebtRupiah)?  $default,) {final _that = this;
switch (_that) {
case _DailyChallengeResult() when $default != null:
return $default(_that.date,_that.levelId,_that.stars,_that.finalMoneyRupiah,_that.outstandingDebtRupiah);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyChallengeResult extends DailyChallengeResult {
  const _DailyChallengeResult({required this.date, required this.levelId, required this.stars, required this.finalMoneyRupiah, required this.outstandingDebtRupiah}): super._();
  factory _DailyChallengeResult.fromJson(Map<String, dynamic> json) => _$DailyChallengeResultFromJson(json);

@override final  ChallengeDate date;
@override final  String levelId;
@override final  int stars;
@override final  int finalMoneyRupiah;
@override final  int outstandingDebtRupiah;

/// Create a copy of DailyChallengeResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyChallengeResultCopyWith<_DailyChallengeResult> get copyWith => __$DailyChallengeResultCopyWithImpl<_DailyChallengeResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyChallengeResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyChallengeResult&&(identical(other.date, date) || other.date == date)&&(identical(other.levelId, levelId) || other.levelId == levelId)&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.finalMoneyRupiah, finalMoneyRupiah) || other.finalMoneyRupiah == finalMoneyRupiah)&&(identical(other.outstandingDebtRupiah, outstandingDebtRupiah) || other.outstandingDebtRupiah == outstandingDebtRupiah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,levelId,stars,finalMoneyRupiah,outstandingDebtRupiah);
}

@override
String toString() {
    return 'DailyChallengeResult(date: $date, levelId: $levelId, stars: $stars, finalMoneyRupiah: $finalMoneyRupiah, outstandingDebtRupiah: $outstandingDebtRupiah)';
}


}

/// @nodoc
abstract mixin class _$DailyChallengeResultCopyWith<$Res> implements $DailyChallengeResultCopyWith<$Res> {
  factory _$DailyChallengeResultCopyWith(_DailyChallengeResult value, $Res Function(_DailyChallengeResult) _then) = __$DailyChallengeResultCopyWithImpl;
@override @useResult
$Res call({
 ChallengeDate date, String levelId, int stars, int finalMoneyRupiah, int outstandingDebtRupiah
});


@override $ChallengeDateCopyWith<$Res> get date;

}
/// @nodoc
class __$DailyChallengeResultCopyWithImpl<$Res>
    implements _$DailyChallengeResultCopyWith<$Res> {
  __$DailyChallengeResultCopyWithImpl(this._self, this._then);

  final _DailyChallengeResult _self;
  final $Res Function(_DailyChallengeResult) _then;

/// Create a copy of DailyChallengeResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? levelId = null,Object? stars = null,Object? finalMoneyRupiah = null,Object? outstandingDebtRupiah = null,}) {
  return _then(_DailyChallengeResult(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as ChallengeDate,levelId: null == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,finalMoneyRupiah: null == finalMoneyRupiah ? _self.finalMoneyRupiah : finalMoneyRupiah // ignore: cast_nullable_to_non_nullable
as int,outstandingDebtRupiah: null == outstandingDebtRupiah ? _self.outstandingDebtRupiah : outstandingDebtRupiah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of DailyChallengeResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChallengeDateCopyWith<$Res> get date {
  
  return $ChallengeDateCopyWith<$Res>(_self.date, (value) {
    return _then(_self.copyWith(date: value));
  });
}
}

// dart format on
