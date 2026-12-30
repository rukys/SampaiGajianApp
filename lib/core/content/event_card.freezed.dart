// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventCard {

 EventId get id; List<int> get levels; EventCategory get category; DayPhase get phase; int get weight; EventConditions get conditions; bool get followUpOnly; String? get npcId; String? get illustration; String? get packId; String? get calendarNote; String get title; String get text; List<Choice> get choices;
/// Create a copy of EventCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventCardCopyWith<EventCard> get copyWith => _$EventCardCopyWithImpl<EventCard>(this as EventCard, _$identity);

  /// Serializes this EventCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventCard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventCard&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.levels, _this.levels)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&(identical(other.conditions, _this.conditions) || other.conditions == _this.conditions)&&(identical(other.followUpOnly, _this.followUpOnly) || other.followUpOnly == _this.followUpOnly)&&(identical(other.npcId, _this.npcId) || other.npcId == _this.npcId)&&(identical(other.illustration, _this.illustration) || other.illustration == _this.illustration)&&(identical(other.packId, _this.packId) || other.packId == _this.packId)&&(identical(other.calendarNote, _this.calendarNote) || other.calendarNote == _this.calendarNote)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.text, _this.text) || other.text == _this.text)&&const DeepCollectionEquality().equals(other.choices, _this.choices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventCard;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.levels),_this.category,_this.phase,_this.weight,_this.conditions,_this.followUpOnly,_this.npcId,_this.illustration,_this.packId,_this.calendarNote,_this.title,_this.text,const DeepCollectionEquality().hash(_this.choices));
}

@override
String toString() {
  final _this = this as EventCard;
  return 'EventCard(id: ${_this.id}, levels: ${_this.levels}, category: ${_this.category}, phase: ${_this.phase}, weight: ${_this.weight}, conditions: ${_this.conditions}, followUpOnly: ${_this.followUpOnly}, npcId: ${_this.npcId}, illustration: ${_this.illustration}, packId: ${_this.packId}, calendarNote: ${_this.calendarNote}, title: ${_this.title}, text: ${_this.text}, choices: ${_this.choices})';
}


}

/// @nodoc
abstract mixin class $EventCardCopyWith<$Res>  {
  factory $EventCardCopyWith(EventCard value, $Res Function(EventCard) _then) = _$EventCardCopyWithImpl;
@useResult
$Res call({
 EventId id, List<int> levels, EventCategory category, DayPhase phase, int weight, EventConditions conditions, bool followUpOnly, String? npcId, String? illustration, String? packId, String? calendarNote, String title, String text, List<Choice> choices
});


$EventConditionsCopyWith<$Res> get conditions;

}
/// @nodoc
class _$EventCardCopyWithImpl<$Res>
    implements $EventCardCopyWith<$Res> {
  _$EventCardCopyWithImpl(this._self, this._then);

  final EventCard _self;
  final $Res Function(EventCard) _then;

/// Create a copy of EventCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? levels = null,Object? category = null,Object? phase = null,Object? weight = null,Object? conditions = null,Object? followUpOnly = null,Object? npcId = freezed,Object? illustration = freezed,Object? packId = freezed,Object? calendarNote = freezed,Object? title = null,Object? text = null,Object? choices = null,}) {
  return _then(EventCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as EventId,levels: null == levels ? _self.levels : levels // ignore: cast_nullable_to_non_nullable
as List<int>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as DayPhase,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as EventConditions,followUpOnly: null == followUpOnly ? _self.followUpOnly : followUpOnly // ignore: cast_nullable_to_non_nullable
as bool,npcId: freezed == npcId ? _self.npcId : npcId // ignore: cast_nullable_to_non_nullable
as String?,illustration: freezed == illustration ? _self.illustration : illustration // ignore: cast_nullable_to_non_nullable
as String?,packId: freezed == packId ? _self.packId : packId // ignore: cast_nullable_to_non_nullable
as String?,calendarNote: freezed == calendarNote ? _self.calendarNote : calendarNote // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<Choice>,
  ));
}
/// Create a copy of EventCard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventConditionsCopyWith<$Res> get conditions {
  
  return $EventConditionsCopyWith<$Res>(_self.conditions, (value) {
    return _then(_self.copyWith(conditions: value));
  });
}
}


/// Adds pattern-matching-related methods to [EventCard].
extension EventCardPatterns on EventCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventCard value)  $default,){
final _that = this;
switch (_that) {
case _EventCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventCard value)?  $default,){
final _that = this;
switch (_that) {
case _EventCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EventId id,  List<int> levels,  EventCategory category,  DayPhase phase,  int weight,  EventConditions conditions,  bool followUpOnly,  String? npcId,  String? illustration,  String? packId,  String? calendarNote,  String title,  String text,  List<Choice> choices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventCard() when $default != null:
return $default(_that.id,_that.levels,_that.category,_that.phase,_that.weight,_that.conditions,_that.followUpOnly,_that.npcId,_that.illustration,_that.packId,_that.calendarNote,_that.title,_that.text,_that.choices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EventId id,  List<int> levels,  EventCategory category,  DayPhase phase,  int weight,  EventConditions conditions,  bool followUpOnly,  String? npcId,  String? illustration,  String? packId,  String? calendarNote,  String title,  String text,  List<Choice> choices)  $default,) {final _that = this;
switch (_that) {
case _EventCard():
return $default(_that.id,_that.levels,_that.category,_that.phase,_that.weight,_that.conditions,_that.followUpOnly,_that.npcId,_that.illustration,_that.packId,_that.calendarNote,_that.title,_that.text,_that.choices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EventId id,  List<int> levels,  EventCategory category,  DayPhase phase,  int weight,  EventConditions conditions,  bool followUpOnly,  String? npcId,  String? illustration,  String? packId,  String? calendarNote,  String title,  String text,  List<Choice> choices)?  $default,) {final _that = this;
switch (_that) {
case _EventCard() when $default != null:
return $default(_that.id,_that.levels,_that.category,_that.phase,_that.weight,_that.conditions,_that.followUpOnly,_that.npcId,_that.illustration,_that.packId,_that.calendarNote,_that.title,_that.text,_that.choices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventCard implements EventCard {
  const _EventCard({required this.id, required  List<int> levels, required this.category, required this.phase, required this.weight, this.conditions = const EventConditions(), this.followUpOnly = false, this.npcId, this.illustration, this.packId, this.calendarNote, required this.title, required this.text, required  List<Choice> choices}): _levels = levels,_choices = choices;
  factory _EventCard.fromJson(Map<String, dynamic> json) => _$EventCardFromJson(json);

@override final  EventId id;
 final  List<int> _levels;
@override List<int> get levels {
  if (_levels is EqualUnmodifiableListView) return _levels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_levels);
}

@override final  EventCategory category;
@override final  DayPhase phase;
@override final  int weight;
@override@JsonKey() final  EventConditions conditions;
@override@JsonKey() final  bool followUpOnly;
@override final  String? npcId;
@override final  String? illustration;
@override final  String? packId;
@override final  String? calendarNote;
@override final  String title;
@override final  String text;
 final  List<Choice> _choices;
@override List<Choice> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}


/// Create a copy of EventCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventCardCopyWith<_EventCard> get copyWith => __$EventCardCopyWithImpl<_EventCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventCardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventCard&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.levels, _levels)&&(identical(other.category, category) || other.category == category)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.conditions, conditions) || other.conditions == conditions)&&(identical(other.followUpOnly, followUpOnly) || other.followUpOnly == followUpOnly)&&(identical(other.npcId, npcId) || other.npcId == npcId)&&(identical(other.illustration, illustration) || other.illustration == illustration)&&(identical(other.packId, packId) || other.packId == packId)&&(identical(other.calendarNote, calendarNote) || other.calendarNote == calendarNote)&&(identical(other.title, title) || other.title == title)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.choices, _choices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_levels),category,phase,weight,conditions,followUpOnly,npcId,illustration,packId,calendarNote,title,text,const DeepCollectionEquality().hash(_choices));
}

@override
String toString() {
    return 'EventCard(id: $id, levels: $levels, category: $category, phase: $phase, weight: $weight, conditions: $conditions, followUpOnly: $followUpOnly, npcId: $npcId, illustration: $illustration, packId: $packId, calendarNote: $calendarNote, title: $title, text: $text, choices: $choices)';
}


}

/// @nodoc
abstract mixin class _$EventCardCopyWith<$Res> implements $EventCardCopyWith<$Res> {
  factory _$EventCardCopyWith(_EventCard value, $Res Function(_EventCard) _then) = __$EventCardCopyWithImpl;
@override @useResult
$Res call({
 EventId id, List<int> levels, EventCategory category, DayPhase phase, int weight, EventConditions conditions, bool followUpOnly, String? npcId, String? illustration, String? packId, String? calendarNote, String title, String text, List<Choice> choices
});


@override $EventConditionsCopyWith<$Res> get conditions;

}
/// @nodoc
class __$EventCardCopyWithImpl<$Res>
    implements _$EventCardCopyWith<$Res> {
  __$EventCardCopyWithImpl(this._self, this._then);

  final _EventCard _self;
  final $Res Function(_EventCard) _then;

/// Create a copy of EventCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? levels = null,Object? category = null,Object? phase = null,Object? weight = null,Object? conditions = null,Object? followUpOnly = null,Object? npcId = freezed,Object? illustration = freezed,Object? packId = freezed,Object? calendarNote = freezed,Object? title = null,Object? text = null,Object? choices = null,}) {
  return _then(_EventCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as EventId,levels: null == levels ? _self._levels : levels // ignore: cast_nullable_to_non_nullable
as List<int>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as EventCategory,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as DayPhase,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as EventConditions,followUpOnly: null == followUpOnly ? _self.followUpOnly : followUpOnly // ignore: cast_nullable_to_non_nullable
as bool,npcId: freezed == npcId ? _self.npcId : npcId // ignore: cast_nullable_to_non_nullable
as String?,illustration: freezed == illustration ? _self.illustration : illustration // ignore: cast_nullable_to_non_nullable
as String?,packId: freezed == packId ? _self.packId : packId // ignore: cast_nullable_to_non_nullable
as String?,calendarNote: freezed == calendarNote ? _self.calendarNote : calendarNote // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<Choice>,
  ));
}

/// Create a copy of EventCard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventConditionsCopyWith<$Res> get conditions {
  
  return $EventConditionsCopyWith<$Res>(_self.conditions, (value) {
    return _then(_self.copyWith(conditions: value));
  });
}
}

// dart format on
