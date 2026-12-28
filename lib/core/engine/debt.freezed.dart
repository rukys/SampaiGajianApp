// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'debt.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Debt {

 int get debtNumber; LoanProductId get loanProductId; TemptationType get type; String get lenderName; int get principalRupiah; int get interestRupiah; int get lateFeeRupiah; int get ratePerMillionPerDay; int get lateFeeRatePerMillionPerDay; int get takenDay; int get dueDay; int get remainingInstallments; int get installmentIntervalDays; bool get hasMissedPayment;
/// Create a copy of Debt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebtCopyWith<Debt> get copyWith => _$DebtCopyWithImpl<Debt>(this as Debt, _$identity);

  /// Serializes this Debt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Debt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Debt&&(identical(other.debtNumber, _this.debtNumber) || other.debtNumber == _this.debtNumber)&&(identical(other.loanProductId, _this.loanProductId) || other.loanProductId == _this.loanProductId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.lenderName, _this.lenderName) || other.lenderName == _this.lenderName)&&(identical(other.principalRupiah, _this.principalRupiah) || other.principalRupiah == _this.principalRupiah)&&(identical(other.interestRupiah, _this.interestRupiah) || other.interestRupiah == _this.interestRupiah)&&(identical(other.lateFeeRupiah, _this.lateFeeRupiah) || other.lateFeeRupiah == _this.lateFeeRupiah)&&(identical(other.ratePerMillionPerDay, _this.ratePerMillionPerDay) || other.ratePerMillionPerDay == _this.ratePerMillionPerDay)&&(identical(other.lateFeeRatePerMillionPerDay, _this.lateFeeRatePerMillionPerDay) || other.lateFeeRatePerMillionPerDay == _this.lateFeeRatePerMillionPerDay)&&(identical(other.takenDay, _this.takenDay) || other.takenDay == _this.takenDay)&&(identical(other.dueDay, _this.dueDay) || other.dueDay == _this.dueDay)&&(identical(other.remainingInstallments, _this.remainingInstallments) || other.remainingInstallments == _this.remainingInstallments)&&(identical(other.installmentIntervalDays, _this.installmentIntervalDays) || other.installmentIntervalDays == _this.installmentIntervalDays)&&(identical(other.hasMissedPayment, _this.hasMissedPayment) || other.hasMissedPayment == _this.hasMissedPayment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Debt;
  return Object.hash(runtimeType,_this.debtNumber,_this.loanProductId,_this.type,_this.lenderName,_this.principalRupiah,_this.interestRupiah,_this.lateFeeRupiah,_this.ratePerMillionPerDay,_this.lateFeeRatePerMillionPerDay,_this.takenDay,_this.dueDay,_this.remainingInstallments,_this.installmentIntervalDays,_this.hasMissedPayment);
}

@override
String toString() {
  final _this = this as Debt;
  return 'Debt(debtNumber: ${_this.debtNumber}, loanProductId: ${_this.loanProductId}, type: ${_this.type}, lenderName: ${_this.lenderName}, principalRupiah: ${_this.principalRupiah}, interestRupiah: ${_this.interestRupiah}, lateFeeRupiah: ${_this.lateFeeRupiah}, ratePerMillionPerDay: ${_this.ratePerMillionPerDay}, lateFeeRatePerMillionPerDay: ${_this.lateFeeRatePerMillionPerDay}, takenDay: ${_this.takenDay}, dueDay: ${_this.dueDay}, remainingInstallments: ${_this.remainingInstallments}, installmentIntervalDays: ${_this.installmentIntervalDays}, hasMissedPayment: ${_this.hasMissedPayment})';
}


}

/// @nodoc
abstract mixin class $DebtCopyWith<$Res>  {
  factory $DebtCopyWith(Debt value, $Res Function(Debt) _then) = _$DebtCopyWithImpl;
@useResult
$Res call({
 int debtNumber, LoanProductId loanProductId, TemptationType type, String lenderName, int principalRupiah, int interestRupiah, int lateFeeRupiah, int ratePerMillionPerDay, int lateFeeRatePerMillionPerDay, int takenDay, int dueDay, int remainingInstallments, int installmentIntervalDays, bool hasMissedPayment
});




}
/// @nodoc
class _$DebtCopyWithImpl<$Res>
    implements $DebtCopyWith<$Res> {
  _$DebtCopyWithImpl(this._self, this._then);

  final Debt _self;
  final $Res Function(Debt) _then;

/// Create a copy of Debt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? debtNumber = null,Object? loanProductId = null,Object? type = null,Object? lenderName = null,Object? principalRupiah = null,Object? interestRupiah = null,Object? lateFeeRupiah = null,Object? ratePerMillionPerDay = null,Object? lateFeeRatePerMillionPerDay = null,Object? takenDay = null,Object? dueDay = null,Object? remainingInstallments = null,Object? installmentIntervalDays = null,Object? hasMissedPayment = null,}) {
  return _then(Debt(
debtNumber: null == debtNumber ? _self.debtNumber : debtNumber // ignore: cast_nullable_to_non_nullable
as int,loanProductId: null == loanProductId ? _self.loanProductId : loanProductId // ignore: cast_nullable_to_non_nullable
as LoanProductId,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TemptationType,lenderName: null == lenderName ? _self.lenderName : lenderName // ignore: cast_nullable_to_non_nullable
as String,principalRupiah: null == principalRupiah ? _self.principalRupiah : principalRupiah // ignore: cast_nullable_to_non_nullable
as int,interestRupiah: null == interestRupiah ? _self.interestRupiah : interestRupiah // ignore: cast_nullable_to_non_nullable
as int,lateFeeRupiah: null == lateFeeRupiah ? _self.lateFeeRupiah : lateFeeRupiah // ignore: cast_nullable_to_non_nullable
as int,ratePerMillionPerDay: null == ratePerMillionPerDay ? _self.ratePerMillionPerDay : ratePerMillionPerDay // ignore: cast_nullable_to_non_nullable
as int,lateFeeRatePerMillionPerDay: null == lateFeeRatePerMillionPerDay ? _self.lateFeeRatePerMillionPerDay : lateFeeRatePerMillionPerDay // ignore: cast_nullable_to_non_nullable
as int,takenDay: null == takenDay ? _self.takenDay : takenDay // ignore: cast_nullable_to_non_nullable
as int,dueDay: null == dueDay ? _self.dueDay : dueDay // ignore: cast_nullable_to_non_nullable
as int,remainingInstallments: null == remainingInstallments ? _self.remainingInstallments : remainingInstallments // ignore: cast_nullable_to_non_nullable
as int,installmentIntervalDays: null == installmentIntervalDays ? _self.installmentIntervalDays : installmentIntervalDays // ignore: cast_nullable_to_non_nullable
as int,hasMissedPayment: null == hasMissedPayment ? _self.hasMissedPayment : hasMissedPayment // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Debt].
extension DebtPatterns on Debt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Debt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Debt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Debt value)  $default,){
final _that = this;
switch (_that) {
case _Debt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Debt value)?  $default,){
final _that = this;
switch (_that) {
case _Debt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int debtNumber,  LoanProductId loanProductId,  TemptationType type,  String lenderName,  int principalRupiah,  int interestRupiah,  int lateFeeRupiah,  int ratePerMillionPerDay,  int lateFeeRatePerMillionPerDay,  int takenDay,  int dueDay,  int remainingInstallments,  int installmentIntervalDays,  bool hasMissedPayment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Debt() when $default != null:
return $default(_that.debtNumber,_that.loanProductId,_that.type,_that.lenderName,_that.principalRupiah,_that.interestRupiah,_that.lateFeeRupiah,_that.ratePerMillionPerDay,_that.lateFeeRatePerMillionPerDay,_that.takenDay,_that.dueDay,_that.remainingInstallments,_that.installmentIntervalDays,_that.hasMissedPayment);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int debtNumber,  LoanProductId loanProductId,  TemptationType type,  String lenderName,  int principalRupiah,  int interestRupiah,  int lateFeeRupiah,  int ratePerMillionPerDay,  int lateFeeRatePerMillionPerDay,  int takenDay,  int dueDay,  int remainingInstallments,  int installmentIntervalDays,  bool hasMissedPayment)  $default,) {final _that = this;
switch (_that) {
case _Debt():
return $default(_that.debtNumber,_that.loanProductId,_that.type,_that.lenderName,_that.principalRupiah,_that.interestRupiah,_that.lateFeeRupiah,_that.ratePerMillionPerDay,_that.lateFeeRatePerMillionPerDay,_that.takenDay,_that.dueDay,_that.remainingInstallments,_that.installmentIntervalDays,_that.hasMissedPayment);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int debtNumber,  LoanProductId loanProductId,  TemptationType type,  String lenderName,  int principalRupiah,  int interestRupiah,  int lateFeeRupiah,  int ratePerMillionPerDay,  int lateFeeRatePerMillionPerDay,  int takenDay,  int dueDay,  int remainingInstallments,  int installmentIntervalDays,  bool hasMissedPayment)?  $default,) {final _that = this;
switch (_that) {
case _Debt() when $default != null:
return $default(_that.debtNumber,_that.loanProductId,_that.type,_that.lenderName,_that.principalRupiah,_that.interestRupiah,_that.lateFeeRupiah,_that.ratePerMillionPerDay,_that.lateFeeRatePerMillionPerDay,_that.takenDay,_that.dueDay,_that.remainingInstallments,_that.installmentIntervalDays,_that.hasMissedPayment);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Debt extends Debt {
  const _Debt({required this.debtNumber, required this.loanProductId, required this.type, required this.lenderName, required this.principalRupiah, this.interestRupiah = 0, this.lateFeeRupiah = 0, required this.ratePerMillionPerDay, required this.lateFeeRatePerMillionPerDay, required this.takenDay, required this.dueDay, this.remainingInstallments = 1, this.installmentIntervalDays = 0, this.hasMissedPayment = false}): super._();
  factory _Debt.fromJson(Map<String, dynamic> json) => _$DebtFromJson(json);

@override final  int debtNumber;
@override final  LoanProductId loanProductId;
@override final  TemptationType type;
@override final  String lenderName;
@override final  int principalRupiah;
@override@JsonKey() final  int interestRupiah;
@override@JsonKey() final  int lateFeeRupiah;
@override final  int ratePerMillionPerDay;
@override final  int lateFeeRatePerMillionPerDay;
@override final  int takenDay;
@override final  int dueDay;
@override@JsonKey() final  int remainingInstallments;
@override@JsonKey() final  int installmentIntervalDays;
@override@JsonKey() final  bool hasMissedPayment;

/// Create a copy of Debt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebtCopyWith<_Debt> get copyWith => __$DebtCopyWithImpl<_Debt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebtToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Debt&&(identical(other.debtNumber, debtNumber) || other.debtNumber == debtNumber)&&(identical(other.loanProductId, loanProductId) || other.loanProductId == loanProductId)&&(identical(other.type, type) || other.type == type)&&(identical(other.lenderName, lenderName) || other.lenderName == lenderName)&&(identical(other.principalRupiah, principalRupiah) || other.principalRupiah == principalRupiah)&&(identical(other.interestRupiah, interestRupiah) || other.interestRupiah == interestRupiah)&&(identical(other.lateFeeRupiah, lateFeeRupiah) || other.lateFeeRupiah == lateFeeRupiah)&&(identical(other.ratePerMillionPerDay, ratePerMillionPerDay) || other.ratePerMillionPerDay == ratePerMillionPerDay)&&(identical(other.lateFeeRatePerMillionPerDay, lateFeeRatePerMillionPerDay) || other.lateFeeRatePerMillionPerDay == lateFeeRatePerMillionPerDay)&&(identical(other.takenDay, takenDay) || other.takenDay == takenDay)&&(identical(other.dueDay, dueDay) || other.dueDay == dueDay)&&(identical(other.remainingInstallments, remainingInstallments) || other.remainingInstallments == remainingInstallments)&&(identical(other.installmentIntervalDays, installmentIntervalDays) || other.installmentIntervalDays == installmentIntervalDays)&&(identical(other.hasMissedPayment, hasMissedPayment) || other.hasMissedPayment == hasMissedPayment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,debtNumber,loanProductId,type,lenderName,principalRupiah,interestRupiah,lateFeeRupiah,ratePerMillionPerDay,lateFeeRatePerMillionPerDay,takenDay,dueDay,remainingInstallments,installmentIntervalDays,hasMissedPayment);
}

@override
String toString() {
    return 'Debt(debtNumber: $debtNumber, loanProductId: $loanProductId, type: $type, lenderName: $lenderName, principalRupiah: $principalRupiah, interestRupiah: $interestRupiah, lateFeeRupiah: $lateFeeRupiah, ratePerMillionPerDay: $ratePerMillionPerDay, lateFeeRatePerMillionPerDay: $lateFeeRatePerMillionPerDay, takenDay: $takenDay, dueDay: $dueDay, remainingInstallments: $remainingInstallments, installmentIntervalDays: $installmentIntervalDays, hasMissedPayment: $hasMissedPayment)';
}


}

/// @nodoc
abstract mixin class _$DebtCopyWith<$Res> implements $DebtCopyWith<$Res> {
  factory _$DebtCopyWith(_Debt value, $Res Function(_Debt) _then) = __$DebtCopyWithImpl;
@override @useResult
$Res call({
 int debtNumber, LoanProductId loanProductId, TemptationType type, String lenderName, int principalRupiah, int interestRupiah, int lateFeeRupiah, int ratePerMillionPerDay, int lateFeeRatePerMillionPerDay, int takenDay, int dueDay, int remainingInstallments, int installmentIntervalDays, bool hasMissedPayment
});




}
/// @nodoc
class __$DebtCopyWithImpl<$Res>
    implements _$DebtCopyWith<$Res> {
  __$DebtCopyWithImpl(this._self, this._then);

  final _Debt _self;
  final $Res Function(_Debt) _then;

/// Create a copy of Debt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? debtNumber = null,Object? loanProductId = null,Object? type = null,Object? lenderName = null,Object? principalRupiah = null,Object? interestRupiah = null,Object? lateFeeRupiah = null,Object? ratePerMillionPerDay = null,Object? lateFeeRatePerMillionPerDay = null,Object? takenDay = null,Object? dueDay = null,Object? remainingInstallments = null,Object? installmentIntervalDays = null,Object? hasMissedPayment = null,}) {
  return _then(_Debt(
debtNumber: null == debtNumber ? _self.debtNumber : debtNumber // ignore: cast_nullable_to_non_nullable
as int,loanProductId: null == loanProductId ? _self.loanProductId : loanProductId // ignore: cast_nullable_to_non_nullable
as LoanProductId,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TemptationType,lenderName: null == lenderName ? _self.lenderName : lenderName // ignore: cast_nullable_to_non_nullable
as String,principalRupiah: null == principalRupiah ? _self.principalRupiah : principalRupiah // ignore: cast_nullable_to_non_nullable
as int,interestRupiah: null == interestRupiah ? _self.interestRupiah : interestRupiah // ignore: cast_nullable_to_non_nullable
as int,lateFeeRupiah: null == lateFeeRupiah ? _self.lateFeeRupiah : lateFeeRupiah // ignore: cast_nullable_to_non_nullable
as int,ratePerMillionPerDay: null == ratePerMillionPerDay ? _self.ratePerMillionPerDay : ratePerMillionPerDay // ignore: cast_nullable_to_non_nullable
as int,lateFeeRatePerMillionPerDay: null == lateFeeRatePerMillionPerDay ? _self.lateFeeRatePerMillionPerDay : lateFeeRatePerMillionPerDay // ignore: cast_nullable_to_non_nullable
as int,takenDay: null == takenDay ? _self.takenDay : takenDay // ignore: cast_nullable_to_non_nullable
as int,dueDay: null == dueDay ? _self.dueDay : dueDay // ignore: cast_nullable_to_non_nullable
as int,remainingInstallments: null == remainingInstallments ? _self.remainingInstallments : remainingInstallments // ignore: cast_nullable_to_non_nullable
as int,installmentIntervalDays: null == installmentIntervalDays ? _self.installmentIntervalDays : installmentIntervalDays // ignore: cast_nullable_to_non_nullable
as int,hasMissedPayment: null == hasMissedPayment ? _self.hasMissedPayment : hasMissedPayment // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
