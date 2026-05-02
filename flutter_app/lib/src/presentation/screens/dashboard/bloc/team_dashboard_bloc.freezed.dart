// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_dashboard_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeamDashboardEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDashboardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeamDashboardEvent()';
}


}

/// @nodoc
class $TeamDashboardEventCopyWith<$Res>  {
$TeamDashboardEventCopyWith(TeamDashboardEvent _, $Res Function(TeamDashboardEvent) __);
}


/// Adds pattern-matching-related methods to [TeamDashboardEvent].
extension TeamDashboardEventPatterns on TeamDashboardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TeamDashboardGetTeamAttendanceEvent value)?  onGetTeamAttendance,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TeamDashboardGetTeamAttendanceEvent() when onGetTeamAttendance != null:
return onGetTeamAttendance(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TeamDashboardGetTeamAttendanceEvent value)  onGetTeamAttendance,}){
final _that = this;
switch (_that) {
case TeamDashboardGetTeamAttendanceEvent():
return onGetTeamAttendance(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TeamDashboardGetTeamAttendanceEvent value)?  onGetTeamAttendance,}){
final _that = this;
switch (_that) {
case TeamDashboardGetTeamAttendanceEvent() when onGetTeamAttendance != null:
return onGetTeamAttendance(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onGetTeamAttendance,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TeamDashboardGetTeamAttendanceEvent() when onGetTeamAttendance != null:
return onGetTeamAttendance();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onGetTeamAttendance,}) {final _that = this;
switch (_that) {
case TeamDashboardGetTeamAttendanceEvent():
return onGetTeamAttendance();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onGetTeamAttendance,}) {final _that = this;
switch (_that) {
case TeamDashboardGetTeamAttendanceEvent() when onGetTeamAttendance != null:
return onGetTeamAttendance();case _:
  return null;

}
}

}

/// @nodoc


class TeamDashboardGetTeamAttendanceEvent implements TeamDashboardEvent {
  const TeamDashboardGetTeamAttendanceEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDashboardGetTeamAttendanceEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeamDashboardEvent.onGetTeamAttendance()';
}


}




/// @nodoc
mixin _$TeamDashboardState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDashboardState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeamDashboardState()';
}


}

/// @nodoc
class $TeamDashboardStateCopyWith<$Res>  {
$TeamDashboardStateCopyWith(TeamDashboardState _, $Res Function(TeamDashboardState) __);
}


/// Adds pattern-matching-related methods to [TeamDashboardState].
extension TeamDashboardStatePatterns on TeamDashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TeamDashboardInitialState value)?  initial,TResult Function( TeamDashboardLoadingState value)?  loading,TResult Function( TeamDashboardLoadedState value)?  loaded,TResult Function( TeamDashboardErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TeamDashboardInitialState() when initial != null:
return initial(_that);case TeamDashboardLoadingState() when loading != null:
return loading(_that);case TeamDashboardLoadedState() when loaded != null:
return loaded(_that);case TeamDashboardErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TeamDashboardInitialState value)  initial,required TResult Function( TeamDashboardLoadingState value)  loading,required TResult Function( TeamDashboardLoadedState value)  loaded,required TResult Function( TeamDashboardErrorState value)  error,}){
final _that = this;
switch (_that) {
case TeamDashboardInitialState():
return initial(_that);case TeamDashboardLoadingState():
return loading(_that);case TeamDashboardLoadedState():
return loaded(_that);case TeamDashboardErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TeamDashboardInitialState value)?  initial,TResult? Function( TeamDashboardLoadingState value)?  loading,TResult? Function( TeamDashboardLoadedState value)?  loaded,TResult? Function( TeamDashboardErrorState value)?  error,}){
final _that = this;
switch (_that) {
case TeamDashboardInitialState() when initial != null:
return initial(_that);case TeamDashboardLoadingState() when loading != null:
return loading(_that);case TeamDashboardLoadedState() when loaded != null:
return loaded(_that);case TeamDashboardErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<TeamAttendanceModel> teamAttendance,  UserModel user)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TeamDashboardInitialState() when initial != null:
return initial();case TeamDashboardLoadingState() when loading != null:
return loading();case TeamDashboardLoadedState() when loaded != null:
return loaded(_that.teamAttendance,_that.user);case TeamDashboardErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<TeamAttendanceModel> teamAttendance,  UserModel user)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case TeamDashboardInitialState():
return initial();case TeamDashboardLoadingState():
return loading();case TeamDashboardLoadedState():
return loaded(_that.teamAttendance,_that.user);case TeamDashboardErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<TeamAttendanceModel> teamAttendance,  UserModel user)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case TeamDashboardInitialState() when initial != null:
return initial();case TeamDashboardLoadingState() when loading != null:
return loading();case TeamDashboardLoadedState() when loaded != null:
return loaded(_that.teamAttendance,_that.user);case TeamDashboardErrorState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class TeamDashboardInitialState implements TeamDashboardState {
  const TeamDashboardInitialState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDashboardInitialState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeamDashboardState.initial()';
}


}




/// @nodoc


class TeamDashboardLoadingState implements TeamDashboardState {
  const TeamDashboardLoadingState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDashboardLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeamDashboardState.loading()';
}


}




/// @nodoc


class TeamDashboardLoadedState implements TeamDashboardState {
  const TeamDashboardLoadedState(final  List<TeamAttendanceModel> teamAttendance, {required this.user}): _teamAttendance = teamAttendance;
  

 final  List<TeamAttendanceModel> _teamAttendance;
 List<TeamAttendanceModel> get teamAttendance {
  if (_teamAttendance is EqualUnmodifiableListView) return _teamAttendance;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_teamAttendance);
}

 final  UserModel user;

/// Create a copy of TeamDashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamDashboardLoadedStateCopyWith<TeamDashboardLoadedState> get copyWith => _$TeamDashboardLoadedStateCopyWithImpl<TeamDashboardLoadedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDashboardLoadedState&&const DeepCollectionEquality().equals(other._teamAttendance, _teamAttendance)&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_teamAttendance),user);

@override
String toString() {
  return 'TeamDashboardState.loaded(teamAttendance: $teamAttendance, user: $user)';
}


}

/// @nodoc
abstract mixin class $TeamDashboardLoadedStateCopyWith<$Res> implements $TeamDashboardStateCopyWith<$Res> {
  factory $TeamDashboardLoadedStateCopyWith(TeamDashboardLoadedState value, $Res Function(TeamDashboardLoadedState) _then) = _$TeamDashboardLoadedStateCopyWithImpl;
@useResult
$Res call({
 List<TeamAttendanceModel> teamAttendance, UserModel user
});




}
/// @nodoc
class _$TeamDashboardLoadedStateCopyWithImpl<$Res>
    implements $TeamDashboardLoadedStateCopyWith<$Res> {
  _$TeamDashboardLoadedStateCopyWithImpl(this._self, this._then);

  final TeamDashboardLoadedState _self;
  final $Res Function(TeamDashboardLoadedState) _then;

/// Create a copy of TeamDashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? teamAttendance = null,Object? user = null,}) {
  return _then(TeamDashboardLoadedState(
null == teamAttendance ? _self._teamAttendance : teamAttendance // ignore: cast_nullable_to_non_nullable
as List<TeamAttendanceModel>,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}


}

/// @nodoc


class TeamDashboardErrorState implements TeamDashboardState {
  const TeamDashboardErrorState(this.message);
  

 final  String message;

/// Create a copy of TeamDashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamDashboardErrorStateCopyWith<TeamDashboardErrorState> get copyWith => _$TeamDashboardErrorStateCopyWithImpl<TeamDashboardErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDashboardErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TeamDashboardState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $TeamDashboardErrorStateCopyWith<$Res> implements $TeamDashboardStateCopyWith<$Res> {
  factory $TeamDashboardErrorStateCopyWith(TeamDashboardErrorState value, $Res Function(TeamDashboardErrorState) _then) = _$TeamDashboardErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$TeamDashboardErrorStateCopyWithImpl<$Res>
    implements $TeamDashboardErrorStateCopyWith<$Res> {
  _$TeamDashboardErrorStateCopyWithImpl(this._self, this._then);

  final TeamDashboardErrorState _self;
  final $Res Function(TeamDashboardErrorState) _then;

/// Create a copy of TeamDashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(TeamDashboardErrorState(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
