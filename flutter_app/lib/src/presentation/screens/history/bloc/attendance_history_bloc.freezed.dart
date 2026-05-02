// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_history_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AttendanceHistoryEvent {

 int get page;
/// Create a copy of AttendanceHistoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceHistoryEventCopyWith<AttendanceHistoryEvent> get copyWith => _$AttendanceHistoryEventCopyWithImpl<AttendanceHistoryEvent>(this as AttendanceHistoryEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryEvent&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'AttendanceHistoryEvent(page: $page)';
}


}

/// @nodoc
abstract mixin class $AttendanceHistoryEventCopyWith<$Res>  {
  factory $AttendanceHistoryEventCopyWith(AttendanceHistoryEvent value, $Res Function(AttendanceHistoryEvent) _then) = _$AttendanceHistoryEventCopyWithImpl;
@useResult
$Res call({
 int page
});




}
/// @nodoc
class _$AttendanceHistoryEventCopyWithImpl<$Res>
    implements $AttendanceHistoryEventCopyWith<$Res> {
  _$AttendanceHistoryEventCopyWithImpl(this._self, this._then);

  final AttendanceHistoryEvent _self;
  final $Res Function(AttendanceHistoryEvent) _then;

/// Create a copy of AttendanceHistoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,}) {
  return _then(_self.copyWith(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceHistoryEvent].
extension AttendanceHistoryEventPatterns on AttendanceHistoryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AttendanceHistoryGetHistoryEvent value)?  onGetHistory,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AttendanceHistoryGetHistoryEvent() when onGetHistory != null:
return onGetHistory(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AttendanceHistoryGetHistoryEvent value)  onGetHistory,}){
final _that = this;
switch (_that) {
case AttendanceHistoryGetHistoryEvent():
return onGetHistory(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AttendanceHistoryGetHistoryEvent value)?  onGetHistory,}){
final _that = this;
switch (_that) {
case AttendanceHistoryGetHistoryEvent() when onGetHistory != null:
return onGetHistory(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int page)?  onGetHistory,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AttendanceHistoryGetHistoryEvent() when onGetHistory != null:
return onGetHistory(_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int page)  onGetHistory,}) {final _that = this;
switch (_that) {
case AttendanceHistoryGetHistoryEvent():
return onGetHistory(_that.page);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int page)?  onGetHistory,}) {final _that = this;
switch (_that) {
case AttendanceHistoryGetHistoryEvent() when onGetHistory != null:
return onGetHistory(_that.page);case _:
  return null;

}
}

}

/// @nodoc


class AttendanceHistoryGetHistoryEvent implements AttendanceHistoryEvent {
  const AttendanceHistoryGetHistoryEvent({this.page = 1});
  

@override@JsonKey() final  int page;

/// Create a copy of AttendanceHistoryEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceHistoryGetHistoryEventCopyWith<AttendanceHistoryGetHistoryEvent> get copyWith => _$AttendanceHistoryGetHistoryEventCopyWithImpl<AttendanceHistoryGetHistoryEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryGetHistoryEvent&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'AttendanceHistoryEvent.onGetHistory(page: $page)';
}


}

/// @nodoc
abstract mixin class $AttendanceHistoryGetHistoryEventCopyWith<$Res> implements $AttendanceHistoryEventCopyWith<$Res> {
  factory $AttendanceHistoryGetHistoryEventCopyWith(AttendanceHistoryGetHistoryEvent value, $Res Function(AttendanceHistoryGetHistoryEvent) _then) = _$AttendanceHistoryGetHistoryEventCopyWithImpl;
@override @useResult
$Res call({
 int page
});




}
/// @nodoc
class _$AttendanceHistoryGetHistoryEventCopyWithImpl<$Res>
    implements $AttendanceHistoryGetHistoryEventCopyWith<$Res> {
  _$AttendanceHistoryGetHistoryEventCopyWithImpl(this._self, this._then);

  final AttendanceHistoryGetHistoryEvent _self;
  final $Res Function(AttendanceHistoryGetHistoryEvent) _then;

/// Create a copy of AttendanceHistoryEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(AttendanceHistoryGetHistoryEvent(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$AttendanceHistoryState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AttendanceHistoryState()';
}


}

/// @nodoc
class $AttendanceHistoryStateCopyWith<$Res>  {
$AttendanceHistoryStateCopyWith(AttendanceHistoryState _, $Res Function(AttendanceHistoryState) __);
}


/// Adds pattern-matching-related methods to [AttendanceHistoryState].
extension AttendanceHistoryStatePatterns on AttendanceHistoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AttendanceHistoryInitialState value)?  initial,TResult Function( AttendanceHistoryLoadingState value)?  loading,TResult Function( AttendanceHistoryLoadedState value)?  loaded,TResult Function( AttendanceHistoryErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AttendanceHistoryInitialState() when initial != null:
return initial(_that);case AttendanceHistoryLoadingState() when loading != null:
return loading(_that);case AttendanceHistoryLoadedState() when loaded != null:
return loaded(_that);case AttendanceHistoryErrorState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AttendanceHistoryInitialState value)  initial,required TResult Function( AttendanceHistoryLoadingState value)  loading,required TResult Function( AttendanceHistoryLoadedState value)  loaded,required TResult Function( AttendanceHistoryErrorState value)  error,}){
final _that = this;
switch (_that) {
case AttendanceHistoryInitialState():
return initial(_that);case AttendanceHistoryLoadingState():
return loading(_that);case AttendanceHistoryLoadedState():
return loaded(_that);case AttendanceHistoryErrorState():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AttendanceHistoryInitialState value)?  initial,TResult? Function( AttendanceHistoryLoadingState value)?  loading,TResult? Function( AttendanceHistoryLoadedState value)?  loaded,TResult? Function( AttendanceHistoryErrorState value)?  error,}){
final _that = this;
switch (_that) {
case AttendanceHistoryInitialState() when initial != null:
return initial(_that);case AttendanceHistoryLoadingState() when loading != null:
return loading(_that);case AttendanceHistoryLoadedState() when loaded != null:
return loaded(_that);case AttendanceHistoryErrorState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( List<AttendanceModel> currentHistory)?  loading,TResult Function( List<AttendanceModel> history,  bool hasReachedMax)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AttendanceHistoryInitialState() when initial != null:
return initial();case AttendanceHistoryLoadingState() when loading != null:
return loading(_that.currentHistory);case AttendanceHistoryLoadedState() when loaded != null:
return loaded(_that.history,_that.hasReachedMax);case AttendanceHistoryErrorState() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( List<AttendanceModel> currentHistory)  loading,required TResult Function( List<AttendanceModel> history,  bool hasReachedMax)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case AttendanceHistoryInitialState():
return initial();case AttendanceHistoryLoadingState():
return loading(_that.currentHistory);case AttendanceHistoryLoadedState():
return loaded(_that.history,_that.hasReachedMax);case AttendanceHistoryErrorState():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( List<AttendanceModel> currentHistory)?  loading,TResult? Function( List<AttendanceModel> history,  bool hasReachedMax)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case AttendanceHistoryInitialState() when initial != null:
return initial();case AttendanceHistoryLoadingState() when loading != null:
return loading(_that.currentHistory);case AttendanceHistoryLoadedState() when loaded != null:
return loaded(_that.history,_that.hasReachedMax);case AttendanceHistoryErrorState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class AttendanceHistoryInitialState implements AttendanceHistoryState {
  const AttendanceHistoryInitialState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryInitialState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AttendanceHistoryState.initial()';
}


}




/// @nodoc


class AttendanceHistoryLoadingState implements AttendanceHistoryState {
  const AttendanceHistoryLoadingState({final  List<AttendanceModel> currentHistory = const []}): _currentHistory = currentHistory;
  

 final  List<AttendanceModel> _currentHistory;
@JsonKey() List<AttendanceModel> get currentHistory {
  if (_currentHistory is EqualUnmodifiableListView) return _currentHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_currentHistory);
}


/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceHistoryLoadingStateCopyWith<AttendanceHistoryLoadingState> get copyWith => _$AttendanceHistoryLoadingStateCopyWithImpl<AttendanceHistoryLoadingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryLoadingState&&const DeepCollectionEquality().equals(other._currentHistory, _currentHistory));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_currentHistory));

@override
String toString() {
  return 'AttendanceHistoryState.loading(currentHistory: $currentHistory)';
}


}

/// @nodoc
abstract mixin class $AttendanceHistoryLoadingStateCopyWith<$Res> implements $AttendanceHistoryStateCopyWith<$Res> {
  factory $AttendanceHistoryLoadingStateCopyWith(AttendanceHistoryLoadingState value, $Res Function(AttendanceHistoryLoadingState) _then) = _$AttendanceHistoryLoadingStateCopyWithImpl;
@useResult
$Res call({
 List<AttendanceModel> currentHistory
});




}
/// @nodoc
class _$AttendanceHistoryLoadingStateCopyWithImpl<$Res>
    implements $AttendanceHistoryLoadingStateCopyWith<$Res> {
  _$AttendanceHistoryLoadingStateCopyWithImpl(this._self, this._then);

  final AttendanceHistoryLoadingState _self;
  final $Res Function(AttendanceHistoryLoadingState) _then;

/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currentHistory = null,}) {
  return _then(AttendanceHistoryLoadingState(
currentHistory: null == currentHistory ? _self._currentHistory : currentHistory // ignore: cast_nullable_to_non_nullable
as List<AttendanceModel>,
  ));
}


}

/// @nodoc


class AttendanceHistoryLoadedState implements AttendanceHistoryState {
  const AttendanceHistoryLoadedState(final  List<AttendanceModel> history, {required this.hasReachedMax}): _history = history;
  

 final  List<AttendanceModel> _history;
 List<AttendanceModel> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

 final  bool hasReachedMax;

/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceHistoryLoadedStateCopyWith<AttendanceHistoryLoadedState> get copyWith => _$AttendanceHistoryLoadedStateCopyWithImpl<AttendanceHistoryLoadedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryLoadedState&&const DeepCollectionEquality().equals(other._history, _history)&&(identical(other.hasReachedMax, hasReachedMax) || other.hasReachedMax == hasReachedMax));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_history),hasReachedMax);

@override
String toString() {
  return 'AttendanceHistoryState.loaded(history: $history, hasReachedMax: $hasReachedMax)';
}


}

/// @nodoc
abstract mixin class $AttendanceHistoryLoadedStateCopyWith<$Res> implements $AttendanceHistoryStateCopyWith<$Res> {
  factory $AttendanceHistoryLoadedStateCopyWith(AttendanceHistoryLoadedState value, $Res Function(AttendanceHistoryLoadedState) _then) = _$AttendanceHistoryLoadedStateCopyWithImpl;
@useResult
$Res call({
 List<AttendanceModel> history, bool hasReachedMax
});




}
/// @nodoc
class _$AttendanceHistoryLoadedStateCopyWithImpl<$Res>
    implements $AttendanceHistoryLoadedStateCopyWith<$Res> {
  _$AttendanceHistoryLoadedStateCopyWithImpl(this._self, this._then);

  final AttendanceHistoryLoadedState _self;
  final $Res Function(AttendanceHistoryLoadedState) _then;

/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? history = null,Object? hasReachedMax = null,}) {
  return _then(AttendanceHistoryLoadedState(
null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<AttendanceModel>,hasReachedMax: null == hasReachedMax ? _self.hasReachedMax : hasReachedMax // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AttendanceHistoryErrorState implements AttendanceHistoryState {
  const AttendanceHistoryErrorState(this.message);
  

 final  String message;

/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceHistoryErrorStateCopyWith<AttendanceHistoryErrorState> get copyWith => _$AttendanceHistoryErrorStateCopyWithImpl<AttendanceHistoryErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceHistoryErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AttendanceHistoryState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $AttendanceHistoryErrorStateCopyWith<$Res> implements $AttendanceHistoryStateCopyWith<$Res> {
  factory $AttendanceHistoryErrorStateCopyWith(AttendanceHistoryErrorState value, $Res Function(AttendanceHistoryErrorState) _then) = _$AttendanceHistoryErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AttendanceHistoryErrorStateCopyWithImpl<$Res>
    implements $AttendanceHistoryErrorStateCopyWith<$Res> {
  _$AttendanceHistoryErrorStateCopyWithImpl(this._self, this._then);

  final AttendanceHistoryErrorState _self;
  final $Res Function(AttendanceHistoryErrorState) _then;

/// Create a copy of AttendanceHistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AttendanceHistoryErrorState(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
