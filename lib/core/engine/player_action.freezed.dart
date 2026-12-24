// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_action.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
PlayerAction _$PlayerActionFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'choiceSelected':
          return ChoiceSelected.fromJson(
            json
          );
                case 'phaseEnded':
          return PhaseEnded.fromJson(
            json
          );
                case 'dayEnded':
          return DayEnded.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'PlayerAction',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$PlayerAction {



  /// Serializes this PlayerAction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerAction);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlayerAction()';
}


}

/// @nodoc
class $PlayerActionCopyWith<$Res>  {
$PlayerActionCopyWith(PlayerAction _, $Res Function(PlayerAction) __);
}


/// Adds pattern-matching-related methods to [PlayerAction].
extension PlayerActionPatterns on PlayerAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChoiceSelected value)?  choiceSelected,TResult Function( PhaseEnded value)?  phaseEnded,TResult Function( DayEnded value)?  dayEnded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChoiceSelected() when choiceSelected != null:
return choiceSelected(_that);case PhaseEnded() when phaseEnded != null:
return phaseEnded(_that);case DayEnded() when dayEnded != null:
return dayEnded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChoiceSelected value)  choiceSelected,required TResult Function( PhaseEnded value)  phaseEnded,required TResult Function( DayEnded value)  dayEnded,}){
final _that = this;
switch (_that) {
case ChoiceSelected():
return choiceSelected(_that);case PhaseEnded():
return phaseEnded(_that);case DayEnded():
return dayEnded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChoiceSelected value)?  choiceSelected,TResult? Function( PhaseEnded value)?  phaseEnded,TResult? Function( DayEnded value)?  dayEnded,}){
final _that = this;
switch (_that) {
case ChoiceSelected() when choiceSelected != null:
return choiceSelected(_that);case PhaseEnded() when phaseEnded != null:
return phaseEnded(_that);case DayEnded() when dayEnded != null:
return dayEnded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int choiceIndex)?  choiceSelected,TResult Function()?  phaseEnded,TResult Function()?  dayEnded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChoiceSelected() when choiceSelected != null:
return choiceSelected(_that.choiceIndex);case PhaseEnded() when phaseEnded != null:
return phaseEnded();case DayEnded() when dayEnded != null:
return dayEnded();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int choiceIndex)  choiceSelected,required TResult Function()  phaseEnded,required TResult Function()  dayEnded,}) {final _that = this;
switch (_that) {
case ChoiceSelected():
return choiceSelected(_that.choiceIndex);case PhaseEnded():
return phaseEnded();case DayEnded():
return dayEnded();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int choiceIndex)?  choiceSelected,TResult? Function()?  phaseEnded,TResult? Function()?  dayEnded,}) {final _that = this;
switch (_that) {
case ChoiceSelected() when choiceSelected != null:
return choiceSelected(_that.choiceIndex);case PhaseEnded() when phaseEnded != null:
return phaseEnded();case DayEnded() when dayEnded != null:
return dayEnded();case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class ChoiceSelected implements PlayerAction {
  const ChoiceSelected({required this.choiceIndex,  String? $type}): $type = $type ?? 'choiceSelected';
  factory ChoiceSelected.fromJson(Map<String, dynamic> json) => _$ChoiceSelectedFromJson(json);

 final  int choiceIndex;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChoiceSelectedCopyWith<ChoiceSelected> get copyWith => _$ChoiceSelectedCopyWithImpl<ChoiceSelected>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChoiceSelectedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChoiceSelected&&(identical(other.choiceIndex, choiceIndex) || other.choiceIndex == choiceIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,choiceIndex);
}

@override
String toString() {
    return 'PlayerAction.choiceSelected(choiceIndex: $choiceIndex)';
}


}

/// @nodoc
abstract mixin class $ChoiceSelectedCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $ChoiceSelectedCopyWith(ChoiceSelected value, $Res Function(ChoiceSelected) _then) = _$ChoiceSelectedCopyWithImpl;
@useResult
$Res call({
 int choiceIndex
});




}
/// @nodoc
class _$ChoiceSelectedCopyWithImpl<$Res>
    implements $ChoiceSelectedCopyWith<$Res> {
  _$ChoiceSelectedCopyWithImpl(this._self, this._then);

  final ChoiceSelected _self;
  final $Res Function(ChoiceSelected) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? choiceIndex = null,}) {
  return _then(ChoiceSelected(
choiceIndex: null == choiceIndex ? _self.choiceIndex : choiceIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class PhaseEnded implements PlayerAction {
  const PhaseEnded({ String? $type}): $type = $type ?? 'phaseEnded';
  factory PhaseEnded.fromJson(Map<String, dynamic> json) => _$PhaseEndedFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$PhaseEndedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PhaseEnded);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlayerAction.phaseEnded()';
}


}




/// @nodoc
@JsonSerializable()

class DayEnded implements PlayerAction {
  const DayEnded({ String? $type}): $type = $type ?? 'dayEnded';
  factory DayEnded.fromJson(Map<String, dynamic> json) => _$DayEndedFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$DayEndedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DayEnded);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlayerAction.dayEnded()';
}


}




// dart format on
