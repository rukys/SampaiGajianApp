// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reference_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReferenceSource {

 SourceId get id; String get title; String get publisher; int get year; String? get note; bool get isFiction;
/// Create a copy of ReferenceSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReferenceSourceCopyWith<ReferenceSource> get copyWith => _$ReferenceSourceCopyWithImpl<ReferenceSource>(this as ReferenceSource, _$identity);

  /// Serializes this ReferenceSource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReferenceSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferenceSource&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.publisher, _this.publisher) || other.publisher == _this.publisher)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.isFiction, _this.isFiction) || other.isFiction == _this.isFiction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReferenceSource;
  return Object.hash(runtimeType,_this.id,_this.title,_this.publisher,_this.year,_this.note,_this.isFiction);
}

@override
String toString() {
  final _this = this as ReferenceSource;
  return 'ReferenceSource(id: ${_this.id}, title: ${_this.title}, publisher: ${_this.publisher}, year: ${_this.year}, note: ${_this.note}, isFiction: ${_this.isFiction})';
}


}

/// @nodoc
abstract mixin class $ReferenceSourceCopyWith<$Res>  {
  factory $ReferenceSourceCopyWith(ReferenceSource value, $Res Function(ReferenceSource) _then) = _$ReferenceSourceCopyWithImpl;
@useResult
$Res call({
 SourceId id, String title, String publisher, int year, String? note, bool isFiction
});




}
/// @nodoc
class _$ReferenceSourceCopyWithImpl<$Res>
    implements $ReferenceSourceCopyWith<$Res> {
  _$ReferenceSourceCopyWithImpl(this._self, this._then);

  final ReferenceSource _self;
  final $Res Function(ReferenceSource) _then;

/// Create a copy of ReferenceSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? publisher = null,Object? year = null,Object? note = freezed,Object? isFiction = null,}) {
  return _then(ReferenceSource(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SourceId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,publisher: null == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,isFiction: null == isFiction ? _self.isFiction : isFiction // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ReferenceSource].
extension ReferenceSourcePatterns on ReferenceSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReferenceSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReferenceSource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReferenceSource value)  $default,){
final _that = this;
switch (_that) {
case _ReferenceSource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReferenceSource value)?  $default,){
final _that = this;
switch (_that) {
case _ReferenceSource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SourceId id,  String title,  String publisher,  int year,  String? note,  bool isFiction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReferenceSource() when $default != null:
return $default(_that.id,_that.title,_that.publisher,_that.year,_that.note,_that.isFiction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SourceId id,  String title,  String publisher,  int year,  String? note,  bool isFiction)  $default,) {final _that = this;
switch (_that) {
case _ReferenceSource():
return $default(_that.id,_that.title,_that.publisher,_that.year,_that.note,_that.isFiction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SourceId id,  String title,  String publisher,  int year,  String? note,  bool isFiction)?  $default,) {final _that = this;
switch (_that) {
case _ReferenceSource() when $default != null:
return $default(_that.id,_that.title,_that.publisher,_that.year,_that.note,_that.isFiction);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReferenceSource implements ReferenceSource {
  const _ReferenceSource({required this.id, required this.title, required this.publisher, required this.year, this.note, this.isFiction = false});
  factory _ReferenceSource.fromJson(Map<String, dynamic> json) => _$ReferenceSourceFromJson(json);

@override final  SourceId id;
@override final  String title;
@override final  String publisher;
@override final  int year;
@override final  String? note;
@override@JsonKey() final  bool isFiction;

/// Create a copy of ReferenceSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReferenceSourceCopyWith<_ReferenceSource> get copyWith => __$ReferenceSourceCopyWithImpl<_ReferenceSource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReferenceSourceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReferenceSource&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.publisher, publisher) || other.publisher == publisher)&&(identical(other.year, year) || other.year == year)&&(identical(other.note, note) || other.note == note)&&(identical(other.isFiction, isFiction) || other.isFiction == isFiction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,publisher,year,note,isFiction);
}

@override
String toString() {
    return 'ReferenceSource(id: $id, title: $title, publisher: $publisher, year: $year, note: $note, isFiction: $isFiction)';
}


}

/// @nodoc
abstract mixin class _$ReferenceSourceCopyWith<$Res> implements $ReferenceSourceCopyWith<$Res> {
  factory _$ReferenceSourceCopyWith(_ReferenceSource value, $Res Function(_ReferenceSource) _then) = __$ReferenceSourceCopyWithImpl;
@override @useResult
$Res call({
 SourceId id, String title, String publisher, int year, String? note, bool isFiction
});




}
/// @nodoc
class __$ReferenceSourceCopyWithImpl<$Res>
    implements _$ReferenceSourceCopyWith<$Res> {
  __$ReferenceSourceCopyWithImpl(this._self, this._then);

  final _ReferenceSource _self;
  final $Res Function(_ReferenceSource) _then;

/// Create a copy of ReferenceSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? publisher = null,Object? year = null,Object? note = freezed,Object? isFiction = null,}) {
  return _then(_ReferenceSource(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as SourceId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,publisher: null == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,isFiction: null == isFiction ? _self.isFiction : isFiction // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
