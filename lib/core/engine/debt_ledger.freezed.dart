// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'debt_ledger.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DebtLedger {

 List<Debt> get debts; int get nextDebtNumber;
/// Create a copy of DebtLedger
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebtLedgerCopyWith<DebtLedger> get copyWith => _$DebtLedgerCopyWithImpl<DebtLedger>(this as DebtLedger, _$identity);

  /// Serializes this DebtLedger to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DebtLedger;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebtLedger&&const DeepCollectionEquality().equals(other.debts, _this.debts)&&(identical(other.nextDebtNumber, _this.nextDebtNumber) || other.nextDebtNumber == _this.nextDebtNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DebtLedger;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.debts),_this.nextDebtNumber);
}

@override
String toString() {
  final _this = this as DebtLedger;
  return 'DebtLedger(debts: ${_this.debts}, nextDebtNumber: ${_this.nextDebtNumber})';
}


}

/// @nodoc
abstract mixin class $DebtLedgerCopyWith<$Res>  {
  factory $DebtLedgerCopyWith(DebtLedger value, $Res Function(DebtLedger) _then) = _$DebtLedgerCopyWithImpl;
@useResult
$Res call({
 List<Debt> debts, int nextDebtNumber
});




}
/// @nodoc
class _$DebtLedgerCopyWithImpl<$Res>
    implements $DebtLedgerCopyWith<$Res> {
  _$DebtLedgerCopyWithImpl(this._self, this._then);

  final DebtLedger _self;
  final $Res Function(DebtLedger) _then;

/// Create a copy of DebtLedger
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? debts = null,Object? nextDebtNumber = null,}) {
  return _then(DebtLedger(
debts: null == debts ? _self.debts : debts // ignore: cast_nullable_to_non_nullable
as List<Debt>,nextDebtNumber: null == nextDebtNumber ? _self.nextDebtNumber : nextDebtNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DebtLedger].
extension DebtLedgerPatterns on DebtLedger {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebtLedger value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebtLedger() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebtLedger value)  $default,){
final _that = this;
switch (_that) {
case _DebtLedger():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebtLedger value)?  $default,){
final _that = this;
switch (_that) {
case _DebtLedger() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Debt> debts,  int nextDebtNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebtLedger() when $default != null:
return $default(_that.debts,_that.nextDebtNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Debt> debts,  int nextDebtNumber)  $default,) {final _that = this;
switch (_that) {
case _DebtLedger():
return $default(_that.debts,_that.nextDebtNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Debt> debts,  int nextDebtNumber)?  $default,) {final _that = this;
switch (_that) {
case _DebtLedger() when $default != null:
return $default(_that.debts,_that.nextDebtNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DebtLedger extends DebtLedger {
  const _DebtLedger({ List<Debt> debts = const <Debt>[], this.nextDebtNumber = 1}): _debts = debts,super._();
  factory _DebtLedger.fromJson(Map<String, dynamic> json) => _$DebtLedgerFromJson(json);

 final  List<Debt> _debts;
@override@JsonKey() List<Debt> get debts {
  if (_debts is EqualUnmodifiableListView) return _debts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_debts);
}

@override@JsonKey() final  int nextDebtNumber;

/// Create a copy of DebtLedger
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebtLedgerCopyWith<_DebtLedger> get copyWith => __$DebtLedgerCopyWithImpl<_DebtLedger>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebtLedgerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebtLedger&&const DeepCollectionEquality().equals(other.debts, _debts)&&(identical(other.nextDebtNumber, nextDebtNumber) || other.nextDebtNumber == nextDebtNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_debts),nextDebtNumber);
}

@override
String toString() {
    return 'DebtLedger(debts: $debts, nextDebtNumber: $nextDebtNumber)';
}


}

/// @nodoc
abstract mixin class _$DebtLedgerCopyWith<$Res> implements $DebtLedgerCopyWith<$Res> {
  factory _$DebtLedgerCopyWith(_DebtLedger value, $Res Function(_DebtLedger) _then) = __$DebtLedgerCopyWithImpl;
@override @useResult
$Res call({
 List<Debt> debts, int nextDebtNumber
});




}
/// @nodoc
class __$DebtLedgerCopyWithImpl<$Res>
    implements _$DebtLedgerCopyWith<$Res> {
  __$DebtLedgerCopyWithImpl(this._self, this._then);

  final _DebtLedger _self;
  final $Res Function(_DebtLedger) _then;

/// Create a copy of DebtLedger
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? debts = null,Object? nextDebtNumber = null,}) {
  return _then(_DebtLedger(
debts: null == debts ? _self._debts : debts // ignore: cast_nullable_to_non_nullable
as List<Debt>,nextDebtNumber: null == nextDebtNumber ? _self.nextDebtNumber : nextDebtNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
