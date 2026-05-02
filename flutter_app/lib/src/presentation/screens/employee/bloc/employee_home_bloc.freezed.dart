// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EmployeeHomeEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EmployeeHomeEvent()';
}


}

/// @nodoc
class $EmployeeHomeEventCopyWith<$Res>  {
$EmployeeHomeEventCopyWith(EmployeeHomeEvent _, $Res Function(EmployeeHomeEvent) __);
}


/// Adds pattern-matching-related methods to [EmployeeHomeEvent].
extension EmployeeHomeEventPatterns on EmployeeHomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EmployeeHomeFetchTodayStatusEvent value)?  onFetchTodayStatus,TResult Function( EmployeeHomeCheckInEvent value)?  onCheckIn,TResult Function( EmployeeHomeCheckOutEvent value)?  onCheckOut,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EmployeeHomeFetchTodayStatusEvent() when onFetchTodayStatus != null:
return onFetchTodayStatus(_that);case EmployeeHomeCheckInEvent() when onCheckIn != null:
return onCheckIn(_that);case EmployeeHomeCheckOutEvent() when onCheckOut != null:
return onCheckOut(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EmployeeHomeFetchTodayStatusEvent value)  onFetchTodayStatus,required TResult Function( EmployeeHomeCheckInEvent value)  onCheckIn,required TResult Function( EmployeeHomeCheckOutEvent value)  onCheckOut,}){
final _that = this;
switch (_that) {
case EmployeeHomeFetchTodayStatusEvent():
return onFetchTodayStatus(_that);case EmployeeHomeCheckInEvent():
return onCheckIn(_that);case EmployeeHomeCheckOutEvent():
return onCheckOut(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EmployeeHomeFetchTodayStatusEvent value)?  onFetchTodayStatus,TResult? Function( EmployeeHomeCheckInEvent value)?  onCheckIn,TResult? Function( EmployeeHomeCheckOutEvent value)?  onCheckOut,}){
final _that = this;
switch (_that) {
case EmployeeHomeFetchTodayStatusEvent() when onFetchTodayStatus != null:
return onFetchTodayStatus(_that);case EmployeeHomeCheckInEvent() when onCheckIn != null:
return onCheckIn(_that);case EmployeeHomeCheckOutEvent() when onCheckOut != null:
return onCheckOut(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onFetchTodayStatus,TResult Function( double lat,  double lng)?  onCheckIn,TResult Function( double lat,  double lng)?  onCheckOut,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EmployeeHomeFetchTodayStatusEvent() when onFetchTodayStatus != null:
return onFetchTodayStatus();case EmployeeHomeCheckInEvent() when onCheckIn != null:
return onCheckIn(_that.lat,_that.lng);case EmployeeHomeCheckOutEvent() when onCheckOut != null:
return onCheckOut(_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onFetchTodayStatus,required TResult Function( double lat,  double lng)  onCheckIn,required TResult Function( double lat,  double lng)  onCheckOut,}) {final _that = this;
switch (_that) {
case EmployeeHomeFetchTodayStatusEvent():
return onFetchTodayStatus();case EmployeeHomeCheckInEvent():
return onCheckIn(_that.lat,_that.lng);case EmployeeHomeCheckOutEvent():
return onCheckOut(_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onFetchTodayStatus,TResult? Function( double lat,  double lng)?  onCheckIn,TResult? Function( double lat,  double lng)?  onCheckOut,}) {final _that = this;
switch (_that) {
case EmployeeHomeFetchTodayStatusEvent() when onFetchTodayStatus != null:
return onFetchTodayStatus();case EmployeeHomeCheckInEvent() when onCheckIn != null:
return onCheckIn(_that.lat,_that.lng);case EmployeeHomeCheckOutEvent() when onCheckOut != null:
return onCheckOut(_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc


class EmployeeHomeFetchTodayStatusEvent implements EmployeeHomeEvent {
  const EmployeeHomeFetchTodayStatusEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeFetchTodayStatusEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EmployeeHomeEvent.onFetchTodayStatus()';
}


}




/// @nodoc


class EmployeeHomeCheckInEvent implements EmployeeHomeEvent {
  const EmployeeHomeCheckInEvent({required this.lat, required this.lng});
  

 final  double lat;
 final  double lng;

/// Create a copy of EmployeeHomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeHomeCheckInEventCopyWith<EmployeeHomeCheckInEvent> get copyWith => _$EmployeeHomeCheckInEventCopyWithImpl<EmployeeHomeCheckInEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeCheckInEvent&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}


@override
int get hashCode => Object.hash(runtimeType,lat,lng);

@override
String toString() {
  return 'EmployeeHomeEvent.onCheckIn(lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class $EmployeeHomeCheckInEventCopyWith<$Res> implements $EmployeeHomeEventCopyWith<$Res> {
  factory $EmployeeHomeCheckInEventCopyWith(EmployeeHomeCheckInEvent value, $Res Function(EmployeeHomeCheckInEvent) _then) = _$EmployeeHomeCheckInEventCopyWithImpl;
@useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class _$EmployeeHomeCheckInEventCopyWithImpl<$Res>
    implements $EmployeeHomeCheckInEventCopyWith<$Res> {
  _$EmployeeHomeCheckInEventCopyWithImpl(this._self, this._then);

  final EmployeeHomeCheckInEvent _self;
  final $Res Function(EmployeeHomeCheckInEvent) _then;

/// Create a copy of EmployeeHomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(EmployeeHomeCheckInEvent(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class EmployeeHomeCheckOutEvent implements EmployeeHomeEvent {
  const EmployeeHomeCheckOutEvent({required this.lat, required this.lng});
  

 final  double lat;
 final  double lng;

/// Create a copy of EmployeeHomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeHomeCheckOutEventCopyWith<EmployeeHomeCheckOutEvent> get copyWith => _$EmployeeHomeCheckOutEventCopyWithImpl<EmployeeHomeCheckOutEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeCheckOutEvent&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}


@override
int get hashCode => Object.hash(runtimeType,lat,lng);

@override
String toString() {
  return 'EmployeeHomeEvent.onCheckOut(lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class $EmployeeHomeCheckOutEventCopyWith<$Res> implements $EmployeeHomeEventCopyWith<$Res> {
  factory $EmployeeHomeCheckOutEventCopyWith(EmployeeHomeCheckOutEvent value, $Res Function(EmployeeHomeCheckOutEvent) _then) = _$EmployeeHomeCheckOutEventCopyWithImpl;
@useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class _$EmployeeHomeCheckOutEventCopyWithImpl<$Res>
    implements $EmployeeHomeCheckOutEventCopyWith<$Res> {
  _$EmployeeHomeCheckOutEventCopyWithImpl(this._self, this._then);

  final EmployeeHomeCheckOutEvent _self;
  final $Res Function(EmployeeHomeCheckOutEvent) _then;

/// Create a copy of EmployeeHomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(EmployeeHomeCheckOutEvent(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$EmployeeHomeState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EmployeeHomeState()';
}


}

/// @nodoc
class $EmployeeHomeStateCopyWith<$Res>  {
$EmployeeHomeStateCopyWith(EmployeeHomeState _, $Res Function(EmployeeHomeState) __);
}


/// Adds pattern-matching-related methods to [EmployeeHomeState].
extension EmployeeHomeStatePatterns on EmployeeHomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EmployeeHomeInitialState value)?  initial,TResult Function( EmployeeHomeLoadingState value)?  loading,TResult Function( EmployeeHomeTodayStatusLoadedState value)?  todayStatusLoaded,TResult Function( EmployeeHomeCheckInSuccessState value)?  checkInSuccess,TResult Function( EmployeeHomeCheckOutSuccessState value)?  checkOutSuccess,TResult Function( EmployeeHomeGeofenceErrorState value)?  geofenceError,TResult Function( EmployeeHomeDuplicateErrorState value)?  duplicateError,TResult Function( EmployeeHomeGpsDeniedErrorState value)?  gpsDeniedError,TResult Function( EmployeeHomeErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EmployeeHomeInitialState() when initial != null:
return initial(_that);case EmployeeHomeLoadingState() when loading != null:
return loading(_that);case EmployeeHomeTodayStatusLoadedState() when todayStatusLoaded != null:
return todayStatusLoaded(_that);case EmployeeHomeCheckInSuccessState() when checkInSuccess != null:
return checkInSuccess(_that);case EmployeeHomeCheckOutSuccessState() when checkOutSuccess != null:
return checkOutSuccess(_that);case EmployeeHomeGeofenceErrorState() when geofenceError != null:
return geofenceError(_that);case EmployeeHomeDuplicateErrorState() when duplicateError != null:
return duplicateError(_that);case EmployeeHomeGpsDeniedErrorState() when gpsDeniedError != null:
return gpsDeniedError(_that);case EmployeeHomeErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EmployeeHomeInitialState value)  initial,required TResult Function( EmployeeHomeLoadingState value)  loading,required TResult Function( EmployeeHomeTodayStatusLoadedState value)  todayStatusLoaded,required TResult Function( EmployeeHomeCheckInSuccessState value)  checkInSuccess,required TResult Function( EmployeeHomeCheckOutSuccessState value)  checkOutSuccess,required TResult Function( EmployeeHomeGeofenceErrorState value)  geofenceError,required TResult Function( EmployeeHomeDuplicateErrorState value)  duplicateError,required TResult Function( EmployeeHomeGpsDeniedErrorState value)  gpsDeniedError,required TResult Function( EmployeeHomeErrorState value)  error,}){
final _that = this;
switch (_that) {
case EmployeeHomeInitialState():
return initial(_that);case EmployeeHomeLoadingState():
return loading(_that);case EmployeeHomeTodayStatusLoadedState():
return todayStatusLoaded(_that);case EmployeeHomeCheckInSuccessState():
return checkInSuccess(_that);case EmployeeHomeCheckOutSuccessState():
return checkOutSuccess(_that);case EmployeeHomeGeofenceErrorState():
return geofenceError(_that);case EmployeeHomeDuplicateErrorState():
return duplicateError(_that);case EmployeeHomeGpsDeniedErrorState():
return gpsDeniedError(_that);case EmployeeHomeErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EmployeeHomeInitialState value)?  initial,TResult? Function( EmployeeHomeLoadingState value)?  loading,TResult? Function( EmployeeHomeTodayStatusLoadedState value)?  todayStatusLoaded,TResult? Function( EmployeeHomeCheckInSuccessState value)?  checkInSuccess,TResult? Function( EmployeeHomeCheckOutSuccessState value)?  checkOutSuccess,TResult? Function( EmployeeHomeGeofenceErrorState value)?  geofenceError,TResult? Function( EmployeeHomeDuplicateErrorState value)?  duplicateError,TResult? Function( EmployeeHomeGpsDeniedErrorState value)?  gpsDeniedError,TResult? Function( EmployeeHomeErrorState value)?  error,}){
final _that = this;
switch (_that) {
case EmployeeHomeInitialState() when initial != null:
return initial(_that);case EmployeeHomeLoadingState() when loading != null:
return loading(_that);case EmployeeHomeTodayStatusLoadedState() when todayStatusLoaded != null:
return todayStatusLoaded(_that);case EmployeeHomeCheckInSuccessState() when checkInSuccess != null:
return checkInSuccess(_that);case EmployeeHomeCheckOutSuccessState() when checkOutSuccess != null:
return checkOutSuccess(_that);case EmployeeHomeGeofenceErrorState() when geofenceError != null:
return geofenceError(_that);case EmployeeHomeDuplicateErrorState() when duplicateError != null:
return duplicateError(_that);case EmployeeHomeGpsDeniedErrorState() when gpsDeniedError != null:
return gpsDeniedError(_that);case EmployeeHomeErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( AttendanceModel? todayRecord,  UserModel user)?  todayStatusLoaded,TResult Function( AttendanceModel record,  UserModel user)?  checkInSuccess,TResult Function( AttendanceModel record,  UserModel user)?  checkOutSuccess,TResult Function( String message)?  geofenceError,TResult Function( String message)?  duplicateError,TResult Function( String message)?  gpsDeniedError,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EmployeeHomeInitialState() when initial != null:
return initial();case EmployeeHomeLoadingState() when loading != null:
return loading();case EmployeeHomeTodayStatusLoadedState() when todayStatusLoaded != null:
return todayStatusLoaded(_that.todayRecord,_that.user);case EmployeeHomeCheckInSuccessState() when checkInSuccess != null:
return checkInSuccess(_that.record,_that.user);case EmployeeHomeCheckOutSuccessState() when checkOutSuccess != null:
return checkOutSuccess(_that.record,_that.user);case EmployeeHomeGeofenceErrorState() when geofenceError != null:
return geofenceError(_that.message);case EmployeeHomeDuplicateErrorState() when duplicateError != null:
return duplicateError(_that.message);case EmployeeHomeGpsDeniedErrorState() when gpsDeniedError != null:
return gpsDeniedError(_that.message);case EmployeeHomeErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( AttendanceModel? todayRecord,  UserModel user)  todayStatusLoaded,required TResult Function( AttendanceModel record,  UserModel user)  checkInSuccess,required TResult Function( AttendanceModel record,  UserModel user)  checkOutSuccess,required TResult Function( String message)  geofenceError,required TResult Function( String message)  duplicateError,required TResult Function( String message)  gpsDeniedError,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case EmployeeHomeInitialState():
return initial();case EmployeeHomeLoadingState():
return loading();case EmployeeHomeTodayStatusLoadedState():
return todayStatusLoaded(_that.todayRecord,_that.user);case EmployeeHomeCheckInSuccessState():
return checkInSuccess(_that.record,_that.user);case EmployeeHomeCheckOutSuccessState():
return checkOutSuccess(_that.record,_that.user);case EmployeeHomeGeofenceErrorState():
return geofenceError(_that.message);case EmployeeHomeDuplicateErrorState():
return duplicateError(_that.message);case EmployeeHomeGpsDeniedErrorState():
return gpsDeniedError(_that.message);case EmployeeHomeErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( AttendanceModel? todayRecord,  UserModel user)?  todayStatusLoaded,TResult? Function( AttendanceModel record,  UserModel user)?  checkInSuccess,TResult? Function( AttendanceModel record,  UserModel user)?  checkOutSuccess,TResult? Function( String message)?  geofenceError,TResult? Function( String message)?  duplicateError,TResult? Function( String message)?  gpsDeniedError,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case EmployeeHomeInitialState() when initial != null:
return initial();case EmployeeHomeLoadingState() when loading != null:
return loading();case EmployeeHomeTodayStatusLoadedState() when todayStatusLoaded != null:
return todayStatusLoaded(_that.todayRecord,_that.user);case EmployeeHomeCheckInSuccessState() when checkInSuccess != null:
return checkInSuccess(_that.record,_that.user);case EmployeeHomeCheckOutSuccessState() when checkOutSuccess != null:
return checkOutSuccess(_that.record,_that.user);case EmployeeHomeGeofenceErrorState() when geofenceError != null:
return geofenceError(_that.message);case EmployeeHomeDuplicateErrorState() when duplicateError != null:
return duplicateError(_that.message);case EmployeeHomeGpsDeniedErrorState() when gpsDeniedError != null:
return gpsDeniedError(_that.message);case EmployeeHomeErrorState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class EmployeeHomeInitialState implements EmployeeHomeState {
  const EmployeeHomeInitialState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeInitialState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EmployeeHomeState.initial()';
}


}




/// @nodoc


class EmployeeHomeLoadingState implements EmployeeHomeState {
  const EmployeeHomeLoadingState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EmployeeHomeState.loading()';
}


}




/// @nodoc


class EmployeeHomeTodayStatusLoadedState implements EmployeeHomeState {
  const EmployeeHomeTodayStatusLoadedState(this.todayRecord, {required this.user});
  

 final  AttendanceModel? todayRecord;
 final  UserModel user;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeHomeTodayStatusLoadedStateCopyWith<EmployeeHomeTodayStatusLoadedState> get copyWith => _$EmployeeHomeTodayStatusLoadedStateCopyWithImpl<EmployeeHomeTodayStatusLoadedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeTodayStatusLoadedState&&(identical(other.todayRecord, todayRecord) || other.todayRecord == todayRecord)&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,todayRecord,user);

@override
String toString() {
  return 'EmployeeHomeState.todayStatusLoaded(todayRecord: $todayRecord, user: $user)';
}


}

/// @nodoc
abstract mixin class $EmployeeHomeTodayStatusLoadedStateCopyWith<$Res> implements $EmployeeHomeStateCopyWith<$Res> {
  factory $EmployeeHomeTodayStatusLoadedStateCopyWith(EmployeeHomeTodayStatusLoadedState value, $Res Function(EmployeeHomeTodayStatusLoadedState) _then) = _$EmployeeHomeTodayStatusLoadedStateCopyWithImpl;
@useResult
$Res call({
 AttendanceModel? todayRecord, UserModel user
});




}
/// @nodoc
class _$EmployeeHomeTodayStatusLoadedStateCopyWithImpl<$Res>
    implements $EmployeeHomeTodayStatusLoadedStateCopyWith<$Res> {
  _$EmployeeHomeTodayStatusLoadedStateCopyWithImpl(this._self, this._then);

  final EmployeeHomeTodayStatusLoadedState _self;
  final $Res Function(EmployeeHomeTodayStatusLoadedState) _then;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? todayRecord = freezed,Object? user = null,}) {
  return _then(EmployeeHomeTodayStatusLoadedState(
freezed == todayRecord ? _self.todayRecord : todayRecord // ignore: cast_nullable_to_non_nullable
as AttendanceModel?,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}


}

/// @nodoc


class EmployeeHomeCheckInSuccessState implements EmployeeHomeState {
  const EmployeeHomeCheckInSuccessState(this.record, {required this.user});
  

 final  AttendanceModel record;
 final  UserModel user;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeHomeCheckInSuccessStateCopyWith<EmployeeHomeCheckInSuccessState> get copyWith => _$EmployeeHomeCheckInSuccessStateCopyWithImpl<EmployeeHomeCheckInSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeCheckInSuccessState&&(identical(other.record, record) || other.record == record)&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,record,user);

@override
String toString() {
  return 'EmployeeHomeState.checkInSuccess(record: $record, user: $user)';
}


}

/// @nodoc
abstract mixin class $EmployeeHomeCheckInSuccessStateCopyWith<$Res> implements $EmployeeHomeStateCopyWith<$Res> {
  factory $EmployeeHomeCheckInSuccessStateCopyWith(EmployeeHomeCheckInSuccessState value, $Res Function(EmployeeHomeCheckInSuccessState) _then) = _$EmployeeHomeCheckInSuccessStateCopyWithImpl;
@useResult
$Res call({
 AttendanceModel record, UserModel user
});




}
/// @nodoc
class _$EmployeeHomeCheckInSuccessStateCopyWithImpl<$Res>
    implements $EmployeeHomeCheckInSuccessStateCopyWith<$Res> {
  _$EmployeeHomeCheckInSuccessStateCopyWithImpl(this._self, this._then);

  final EmployeeHomeCheckInSuccessState _self;
  final $Res Function(EmployeeHomeCheckInSuccessState) _then;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? record = null,Object? user = null,}) {
  return _then(EmployeeHomeCheckInSuccessState(
null == record ? _self.record : record // ignore: cast_nullable_to_non_nullable
as AttendanceModel,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}


}

/// @nodoc


class EmployeeHomeCheckOutSuccessState implements EmployeeHomeState {
  const EmployeeHomeCheckOutSuccessState(this.record, {required this.user});
  

 final  AttendanceModel record;
 final  UserModel user;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeHomeCheckOutSuccessStateCopyWith<EmployeeHomeCheckOutSuccessState> get copyWith => _$EmployeeHomeCheckOutSuccessStateCopyWithImpl<EmployeeHomeCheckOutSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeCheckOutSuccessState&&(identical(other.record, record) || other.record == record)&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,record,user);

@override
String toString() {
  return 'EmployeeHomeState.checkOutSuccess(record: $record, user: $user)';
}


}

/// @nodoc
abstract mixin class $EmployeeHomeCheckOutSuccessStateCopyWith<$Res> implements $EmployeeHomeStateCopyWith<$Res> {
  factory $EmployeeHomeCheckOutSuccessStateCopyWith(EmployeeHomeCheckOutSuccessState value, $Res Function(EmployeeHomeCheckOutSuccessState) _then) = _$EmployeeHomeCheckOutSuccessStateCopyWithImpl;
@useResult
$Res call({
 AttendanceModel record, UserModel user
});




}
/// @nodoc
class _$EmployeeHomeCheckOutSuccessStateCopyWithImpl<$Res>
    implements $EmployeeHomeCheckOutSuccessStateCopyWith<$Res> {
  _$EmployeeHomeCheckOutSuccessStateCopyWithImpl(this._self, this._then);

  final EmployeeHomeCheckOutSuccessState _self;
  final $Res Function(EmployeeHomeCheckOutSuccessState) _then;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? record = null,Object? user = null,}) {
  return _then(EmployeeHomeCheckOutSuccessState(
null == record ? _self.record : record // ignore: cast_nullable_to_non_nullable
as AttendanceModel,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}


}

/// @nodoc


class EmployeeHomeGeofenceErrorState implements EmployeeHomeState {
  const EmployeeHomeGeofenceErrorState(this.message);
  

 final  String message;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeHomeGeofenceErrorStateCopyWith<EmployeeHomeGeofenceErrorState> get copyWith => _$EmployeeHomeGeofenceErrorStateCopyWithImpl<EmployeeHomeGeofenceErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeGeofenceErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'EmployeeHomeState.geofenceError(message: $message)';
}


}

/// @nodoc
abstract mixin class $EmployeeHomeGeofenceErrorStateCopyWith<$Res> implements $EmployeeHomeStateCopyWith<$Res> {
  factory $EmployeeHomeGeofenceErrorStateCopyWith(EmployeeHomeGeofenceErrorState value, $Res Function(EmployeeHomeGeofenceErrorState) _then) = _$EmployeeHomeGeofenceErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$EmployeeHomeGeofenceErrorStateCopyWithImpl<$Res>
    implements $EmployeeHomeGeofenceErrorStateCopyWith<$Res> {
  _$EmployeeHomeGeofenceErrorStateCopyWithImpl(this._self, this._then);

  final EmployeeHomeGeofenceErrorState _self;
  final $Res Function(EmployeeHomeGeofenceErrorState) _then;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(EmployeeHomeGeofenceErrorState(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EmployeeHomeDuplicateErrorState implements EmployeeHomeState {
  const EmployeeHomeDuplicateErrorState(this.message);
  

 final  String message;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeHomeDuplicateErrorStateCopyWith<EmployeeHomeDuplicateErrorState> get copyWith => _$EmployeeHomeDuplicateErrorStateCopyWithImpl<EmployeeHomeDuplicateErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeDuplicateErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'EmployeeHomeState.duplicateError(message: $message)';
}


}

/// @nodoc
abstract mixin class $EmployeeHomeDuplicateErrorStateCopyWith<$Res> implements $EmployeeHomeStateCopyWith<$Res> {
  factory $EmployeeHomeDuplicateErrorStateCopyWith(EmployeeHomeDuplicateErrorState value, $Res Function(EmployeeHomeDuplicateErrorState) _then) = _$EmployeeHomeDuplicateErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$EmployeeHomeDuplicateErrorStateCopyWithImpl<$Res>
    implements $EmployeeHomeDuplicateErrorStateCopyWith<$Res> {
  _$EmployeeHomeDuplicateErrorStateCopyWithImpl(this._self, this._then);

  final EmployeeHomeDuplicateErrorState _self;
  final $Res Function(EmployeeHomeDuplicateErrorState) _then;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(EmployeeHomeDuplicateErrorState(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EmployeeHomeGpsDeniedErrorState implements EmployeeHomeState {
  const EmployeeHomeGpsDeniedErrorState(this.message);
  

 final  String message;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeHomeGpsDeniedErrorStateCopyWith<EmployeeHomeGpsDeniedErrorState> get copyWith => _$EmployeeHomeGpsDeniedErrorStateCopyWithImpl<EmployeeHomeGpsDeniedErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeGpsDeniedErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'EmployeeHomeState.gpsDeniedError(message: $message)';
}


}

/// @nodoc
abstract mixin class $EmployeeHomeGpsDeniedErrorStateCopyWith<$Res> implements $EmployeeHomeStateCopyWith<$Res> {
  factory $EmployeeHomeGpsDeniedErrorStateCopyWith(EmployeeHomeGpsDeniedErrorState value, $Res Function(EmployeeHomeGpsDeniedErrorState) _then) = _$EmployeeHomeGpsDeniedErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$EmployeeHomeGpsDeniedErrorStateCopyWithImpl<$Res>
    implements $EmployeeHomeGpsDeniedErrorStateCopyWith<$Res> {
  _$EmployeeHomeGpsDeniedErrorStateCopyWithImpl(this._self, this._then);

  final EmployeeHomeGpsDeniedErrorState _self;
  final $Res Function(EmployeeHomeGpsDeniedErrorState) _then;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(EmployeeHomeGpsDeniedErrorState(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EmployeeHomeErrorState implements EmployeeHomeState {
  const EmployeeHomeErrorState(this.message);
  

 final  String message;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeHomeErrorStateCopyWith<EmployeeHomeErrorState> get copyWith => _$EmployeeHomeErrorStateCopyWithImpl<EmployeeHomeErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeHomeErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'EmployeeHomeState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $EmployeeHomeErrorStateCopyWith<$Res> implements $EmployeeHomeStateCopyWith<$Res> {
  factory $EmployeeHomeErrorStateCopyWith(EmployeeHomeErrorState value, $Res Function(EmployeeHomeErrorState) _then) = _$EmployeeHomeErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$EmployeeHomeErrorStateCopyWithImpl<$Res>
    implements $EmployeeHomeErrorStateCopyWith<$Res> {
  _$EmployeeHomeErrorStateCopyWithImpl(this._self, this._then);

  final EmployeeHomeErrorState _self;
  final $Res Function(EmployeeHomeErrorState) _then;

/// Create a copy of EmployeeHomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(EmployeeHomeErrorState(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
