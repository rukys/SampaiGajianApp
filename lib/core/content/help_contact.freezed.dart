// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'help_contact.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HelpContact {

 String get id; String get name; String get description; String? get contact; SourceId get sourceId; String? get lastCheckedOn;
/// Create a copy of HelpContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HelpContactCopyWith<HelpContact> get copyWith => _$HelpContactCopyWithImpl<HelpContact>(this as HelpContact, _$identity);

  /// Serializes this HelpContact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HelpContact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpContact&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.contact, _this.contact) || other.contact == _this.contact)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.lastCheckedOn, _this.lastCheckedOn) || other.lastCheckedOn == _this.lastCheckedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HelpContact;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.contact,_this.sourceId,_this.lastCheckedOn);
}

@override
String toString() {
  final _this = this as HelpContact;
  return 'HelpContact(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, contact: ${_this.contact}, sourceId: ${_this.sourceId}, lastCheckedOn: ${_this.lastCheckedOn})';
}


}

/// @nodoc
abstract mixin class $HelpContactCopyWith<$Res>  {
  factory $HelpContactCopyWith(HelpContact value, $Res Function(HelpContact) _then) = _$HelpContactCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String? contact, SourceId sourceId, String? lastCheckedOn
});




}
/// @nodoc
class _$HelpContactCopyWithImpl<$Res>
    implements $HelpContactCopyWith<$Res> {
  _$HelpContactCopyWithImpl(this._self, this._then);

  final HelpContact _self;
  final $Res Function(HelpContact) _then;

/// Create a copy of HelpContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? contact = freezed,Object? sourceId = null,Object? lastCheckedOn = freezed,}) {
  return _then(HelpContact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String?,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as SourceId,lastCheckedOn: freezed == lastCheckedOn ? _self.lastCheckedOn : lastCheckedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HelpContact].
extension HelpContactPatterns on HelpContact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HelpContact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HelpContact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HelpContact value)  $default,){
final _that = this;
switch (_that) {
case _HelpContact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HelpContact value)?  $default,){
final _that = this;
switch (_that) {
case _HelpContact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String? contact,  SourceId sourceId,  String? lastCheckedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HelpContact() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.contact,_that.sourceId,_that.lastCheckedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String? contact,  SourceId sourceId,  String? lastCheckedOn)  $default,) {final _that = this;
switch (_that) {
case _HelpContact():
return $default(_that.id,_that.name,_that.description,_that.contact,_that.sourceId,_that.lastCheckedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String? contact,  SourceId sourceId,  String? lastCheckedOn)?  $default,) {final _that = this;
switch (_that) {
case _HelpContact() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.contact,_that.sourceId,_that.lastCheckedOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HelpContact implements HelpContact {
  const _HelpContact({required this.id, required this.name, required this.description, required this.contact, required this.sourceId, this.lastCheckedOn});
  factory _HelpContact.fromJson(Map<String, dynamic> json) => _$HelpContactFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String? contact;
@override final  SourceId sourceId;
@override final  String? lastCheckedOn;

/// Create a copy of HelpContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HelpContactCopyWith<_HelpContact> get copyWith => __$HelpContactCopyWithImpl<_HelpContact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HelpContactToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HelpContact&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.lastCheckedOn, lastCheckedOn) || other.lastCheckedOn == lastCheckedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,contact,sourceId,lastCheckedOn);
}

@override
String toString() {
    return 'HelpContact(id: $id, name: $name, description: $description, contact: $contact, sourceId: $sourceId, lastCheckedOn: $lastCheckedOn)';
}


}

/// @nodoc
abstract mixin class _$HelpContactCopyWith<$Res> implements $HelpContactCopyWith<$Res> {
  factory _$HelpContactCopyWith(_HelpContact value, $Res Function(_HelpContact) _then) = __$HelpContactCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String? contact, SourceId sourceId, String? lastCheckedOn
});




}
/// @nodoc
class __$HelpContactCopyWithImpl<$Res>
    implements _$HelpContactCopyWith<$Res> {
  __$HelpContactCopyWithImpl(this._self, this._then);

  final _HelpContact _self;
  final $Res Function(_HelpContact) _then;

/// Create a copy of HelpContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? contact = freezed,Object? sourceId = null,Object? lastCheckedOn = freezed,}) {
  return _then(_HelpContact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String?,sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as SourceId,lastCheckedOn: freezed == lastCheckedOn ? _self.lastCheckedOn : lastCheckedOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
