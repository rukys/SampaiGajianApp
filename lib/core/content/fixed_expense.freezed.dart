// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fixed_expense.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FixedExpense {

 String get id; String get label; EventCategory get category; int? get amountRupiah; SourceId? get amountSourceId;
/// Create a copy of FixedExpense
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FixedExpenseCopyWith<FixedExpense> get copyWith => _$FixedExpenseCopyWithImpl<FixedExpense>(this as FixedExpense, _$identity);

  /// Serializes this FixedExpense to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FixedExpense;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FixedExpense&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.amountRupiah, _this.amountRupiah) || other.amountRupiah == _this.amountRupiah)&&(identical(other.amountSourceId, _this.amountSourceId) || other.amountSourceId == _this.amountSourceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FixedExpense;
  return Object.hash(runtimeType,_this.id,_this.label,_this.category,_this.amountRupiah,_this.amountSourceId);
}

@override
String toString() {
  final _this = this as FixedExpense;
  return 'FixedExpense(id: ${_this.id}, label: ${_this.label}, category: ${_this.category}, amountRupiah: ${_this.amountRupiah}, amountSourceId: ${_this.amountSourceId})';
}


}

/// @nodoc
abstract mixin class $FixedExpenseCopyWith<$Res>  {
  factory $FixedExpenseCopyWith(FixedExpense value, $Res Function(FixedExpense) _then) = _$FixedExpenseCopyWithImpl;
@useResult
$Res call({
 String id, String label, EventCategory category, int? amountRupiah, SourceId? amountSourceId
});




}
/// @nodoc
class _$FixedExpenseCopyWithImpl<$Res>
    implements $FixedExpenseCopyWith<$Res> {
  _$FixedExpenseCopyWithImpl(this._self, this._then);

  final FixedExpense _self;
  final $Res Function(FixedExpense) _then;

/// Create a copy of FixedExpense
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? category = null,Object? amountRupiah = freezed,Object? amountSourceId = freezed,}) {
  return _then(FixedExpense(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,amountRupiah: freezed == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int?,amountSourceId: freezed == amountSourceId ? _self.amountSourceId : amountSourceId // ignore: cast_nullable_to_non_nullable
as SourceId?,
  ));
}

}


/// Adds pattern-matching-related methods to [FixedExpense].
extension FixedExpensePatterns on FixedExpense {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FixedExpense value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FixedExpense() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FixedExpense value)  $default,){
final _that = this;
switch (_that) {
case _FixedExpense():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FixedExpense value)?  $default,){
final _that = this;
switch (_that) {
case _FixedExpense() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  EventCategory category,  int? amountRupiah,  SourceId? amountSourceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FixedExpense() when $default != null:
return $default(_that.id,_that.label,_that.category,_that.amountRupiah,_that.amountSourceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  EventCategory category,  int? amountRupiah,  SourceId? amountSourceId)  $default,) {final _that = this;
switch (_that) {
case _FixedExpense():
return $default(_that.id,_that.label,_that.category,_that.amountRupiah,_that.amountSourceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  EventCategory category,  int? amountRupiah,  SourceId? amountSourceId)?  $default,) {final _that = this;
switch (_that) {
case _FixedExpense() when $default != null:
return $default(_that.id,_that.label,_that.category,_that.amountRupiah,_that.amountSourceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FixedExpense implements FixedExpense {
  const _FixedExpense({required this.id, required this.label, required this.category, required this.amountRupiah, this.amountSourceId});
  factory _FixedExpense.fromJson(Map<String, dynamic> json) => _$FixedExpenseFromJson(json);

@override final  String id;
@override final  String label;
@override final  EventCategory category;
@override final  int? amountRupiah;
@override final  SourceId? amountSourceId;

/// Create a copy of FixedExpense
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FixedExpenseCopyWith<_FixedExpense> get copyWith => __$FixedExpenseCopyWithImpl<_FixedExpense>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FixedExpenseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FixedExpense&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.category, category) || other.category == category)&&(identical(other.amountRupiah, amountRupiah) || other.amountRupiah == amountRupiah)&&(identical(other.amountSourceId, amountSourceId) || other.amountSourceId == amountSourceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,category,amountRupiah,amountSourceId);
}

@override
String toString() {
    return 'FixedExpense(id: $id, label: $label, category: $category, amountRupiah: $amountRupiah, amountSourceId: $amountSourceId)';
}


}

/// @nodoc
abstract mixin class _$FixedExpenseCopyWith<$Res> implements $FixedExpenseCopyWith<$Res> {
  factory _$FixedExpenseCopyWith(_FixedExpense value, $Res Function(_FixedExpense) _then) = __$FixedExpenseCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, EventCategory category, int? amountRupiah, SourceId? amountSourceId
});




}
/// @nodoc
class __$FixedExpenseCopyWithImpl<$Res>
    implements _$FixedExpenseCopyWith<$Res> {
  __$FixedExpenseCopyWithImpl(this._self, this._then);

  final _FixedExpense _self;
  final $Res Function(_FixedExpense) _then;

/// Create a copy of FixedExpense
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? category = null,Object? amountRupiah = freezed,Object? amountSourceId = freezed,}) {
  return _then(_FixedExpense(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,amountRupiah: freezed == amountRupiah ? _self.amountRupiah : amountRupiah // ignore: cast_nullable_to_non_nullable
as int?,amountSourceId: freezed == amountSourceId ? _self.amountSourceId : amountSourceId // ignore: cast_nullable_to_non_nullable
as SourceId?,
  ));
}


}

// dart format on
