// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginEvent()';
}


}

/// @nodoc
class $LoginEventCopyWith<$Res>  {
$LoginEventCopyWith(LoginEvent _, $Res Function(LoginEvent) __);
}


/// Adds pattern-matching-related methods to [LoginEvent].
extension LoginEventPatterns on LoginEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoginLoadUsersEvent value)?  onLoadUsers,TResult Function( LoginSelectUserEvent value)?  onSelectUser,TResult Function( LoginCheckSessionEvent value)?  onCheckSession,TResult Function( LoginLogoutEvent value)?  onLogout,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoginLoadUsersEvent() when onLoadUsers != null:
return onLoadUsers(_that);case LoginSelectUserEvent() when onSelectUser != null:
return onSelectUser(_that);case LoginCheckSessionEvent() when onCheckSession != null:
return onCheckSession(_that);case LoginLogoutEvent() when onLogout != null:
return onLogout(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoginLoadUsersEvent value)  onLoadUsers,required TResult Function( LoginSelectUserEvent value)  onSelectUser,required TResult Function( LoginCheckSessionEvent value)  onCheckSession,required TResult Function( LoginLogoutEvent value)  onLogout,}){
final _that = this;
switch (_that) {
case LoginLoadUsersEvent():
return onLoadUsers(_that);case LoginSelectUserEvent():
return onSelectUser(_that);case LoginCheckSessionEvent():
return onCheckSession(_that);case LoginLogoutEvent():
return onLogout(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoginLoadUsersEvent value)?  onLoadUsers,TResult? Function( LoginSelectUserEvent value)?  onSelectUser,TResult? Function( LoginCheckSessionEvent value)?  onCheckSession,TResult? Function( LoginLogoutEvent value)?  onLogout,}){
final _that = this;
switch (_that) {
case LoginLoadUsersEvent() when onLoadUsers != null:
return onLoadUsers(_that);case LoginSelectUserEvent() when onSelectUser != null:
return onSelectUser(_that);case LoginCheckSessionEvent() when onCheckSession != null:
return onCheckSession(_that);case LoginLogoutEvent() when onLogout != null:
return onLogout(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onLoadUsers,TResult Function( UserModel user)?  onSelectUser,TResult Function()?  onCheckSession,TResult Function()?  onLogout,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoginLoadUsersEvent() when onLoadUsers != null:
return onLoadUsers();case LoginSelectUserEvent() when onSelectUser != null:
return onSelectUser(_that.user);case LoginCheckSessionEvent() when onCheckSession != null:
return onCheckSession();case LoginLogoutEvent() when onLogout != null:
return onLogout();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onLoadUsers,required TResult Function( UserModel user)  onSelectUser,required TResult Function()  onCheckSession,required TResult Function()  onLogout,}) {final _that = this;
switch (_that) {
case LoginLoadUsersEvent():
return onLoadUsers();case LoginSelectUserEvent():
return onSelectUser(_that.user);case LoginCheckSessionEvent():
return onCheckSession();case LoginLogoutEvent():
return onLogout();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onLoadUsers,TResult? Function( UserModel user)?  onSelectUser,TResult? Function()?  onCheckSession,TResult? Function()?  onLogout,}) {final _that = this;
switch (_that) {
case LoginLoadUsersEvent() when onLoadUsers != null:
return onLoadUsers();case LoginSelectUserEvent() when onSelectUser != null:
return onSelectUser(_that.user);case LoginCheckSessionEvent() when onCheckSession != null:
return onCheckSession();case LoginLogoutEvent() when onLogout != null:
return onLogout();case _:
  return null;

}
}

}

/// @nodoc


class LoginLoadUsersEvent implements LoginEvent {
  const LoginLoadUsersEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginLoadUsersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginEvent.onLoadUsers()';
}


}




/// @nodoc


class LoginSelectUserEvent implements LoginEvent {
  const LoginSelectUserEvent(this.user);
  

 final  UserModel user;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginSelectUserEventCopyWith<LoginSelectUserEvent> get copyWith => _$LoginSelectUserEventCopyWithImpl<LoginSelectUserEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSelectUserEvent&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'LoginEvent.onSelectUser(user: $user)';
}


}

/// @nodoc
abstract mixin class $LoginSelectUserEventCopyWith<$Res> implements $LoginEventCopyWith<$Res> {
  factory $LoginSelectUserEventCopyWith(LoginSelectUserEvent value, $Res Function(LoginSelectUserEvent) _then) = _$LoginSelectUserEventCopyWithImpl;
@useResult
$Res call({
 UserModel user
});




}
/// @nodoc
class _$LoginSelectUserEventCopyWithImpl<$Res>
    implements $LoginSelectUserEventCopyWith<$Res> {
  _$LoginSelectUserEventCopyWithImpl(this._self, this._then);

  final LoginSelectUserEvent _self;
  final $Res Function(LoginSelectUserEvent) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(LoginSelectUserEvent(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}


}

/// @nodoc


class LoginCheckSessionEvent implements LoginEvent {
  const LoginCheckSessionEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginCheckSessionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginEvent.onCheckSession()';
}


}




/// @nodoc


class LoginLogoutEvent implements LoginEvent {
  const LoginLogoutEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginLogoutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginEvent.onLogout()';
}


}




/// @nodoc
mixin _$LoginState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState()';
}


}

/// @nodoc
class $LoginStateCopyWith<$Res>  {
$LoginStateCopyWith(LoginState _, $Res Function(LoginState) __);
}


/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoginInitialState value)?  initial,TResult Function( LoginLoadingState value)?  loading,TResult Function( LoginUsersLoadedState value)?  usersLoaded,TResult Function( LoginErrorState value)?  error,TResult Function( LoginAuthenticatedState value)?  authenticated,TResult Function( LoginUnauthenticatedState value)?  unauthenticated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoginInitialState() when initial != null:
return initial(_that);case LoginLoadingState() when loading != null:
return loading(_that);case LoginUsersLoadedState() when usersLoaded != null:
return usersLoaded(_that);case LoginErrorState() when error != null:
return error(_that);case LoginAuthenticatedState() when authenticated != null:
return authenticated(_that);case LoginUnauthenticatedState() when unauthenticated != null:
return unauthenticated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoginInitialState value)  initial,required TResult Function( LoginLoadingState value)  loading,required TResult Function( LoginUsersLoadedState value)  usersLoaded,required TResult Function( LoginErrorState value)  error,required TResult Function( LoginAuthenticatedState value)  authenticated,required TResult Function( LoginUnauthenticatedState value)  unauthenticated,}){
final _that = this;
switch (_that) {
case LoginInitialState():
return initial(_that);case LoginLoadingState():
return loading(_that);case LoginUsersLoadedState():
return usersLoaded(_that);case LoginErrorState():
return error(_that);case LoginAuthenticatedState():
return authenticated(_that);case LoginUnauthenticatedState():
return unauthenticated(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoginInitialState value)?  initial,TResult? Function( LoginLoadingState value)?  loading,TResult? Function( LoginUsersLoadedState value)?  usersLoaded,TResult? Function( LoginErrorState value)?  error,TResult? Function( LoginAuthenticatedState value)?  authenticated,TResult? Function( LoginUnauthenticatedState value)?  unauthenticated,}){
final _that = this;
switch (_that) {
case LoginInitialState() when initial != null:
return initial(_that);case LoginLoadingState() when loading != null:
return loading(_that);case LoginUsersLoadedState() when usersLoaded != null:
return usersLoaded(_that);case LoginErrorState() when error != null:
return error(_that);case LoginAuthenticatedState() when authenticated != null:
return authenticated(_that);case LoginUnauthenticatedState() when unauthenticated != null:
return unauthenticated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<UserModel> users)?  usersLoaded,TResult Function( String message)?  error,TResult Function( UserModel user)?  authenticated,TResult Function()?  unauthenticated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoginInitialState() when initial != null:
return initial();case LoginLoadingState() when loading != null:
return loading();case LoginUsersLoadedState() when usersLoaded != null:
return usersLoaded(_that.users);case LoginErrorState() when error != null:
return error(_that.message);case LoginAuthenticatedState() when authenticated != null:
return authenticated(_that.user);case LoginUnauthenticatedState() when unauthenticated != null:
return unauthenticated();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<UserModel> users)  usersLoaded,required TResult Function( String message)  error,required TResult Function( UserModel user)  authenticated,required TResult Function()  unauthenticated,}) {final _that = this;
switch (_that) {
case LoginInitialState():
return initial();case LoginLoadingState():
return loading();case LoginUsersLoadedState():
return usersLoaded(_that.users);case LoginErrorState():
return error(_that.message);case LoginAuthenticatedState():
return authenticated(_that.user);case LoginUnauthenticatedState():
return unauthenticated();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<UserModel> users)?  usersLoaded,TResult? Function( String message)?  error,TResult? Function( UserModel user)?  authenticated,TResult? Function()?  unauthenticated,}) {final _that = this;
switch (_that) {
case LoginInitialState() when initial != null:
return initial();case LoginLoadingState() when loading != null:
return loading();case LoginUsersLoadedState() when usersLoaded != null:
return usersLoaded(_that.users);case LoginErrorState() when error != null:
return error(_that.message);case LoginAuthenticatedState() when authenticated != null:
return authenticated(_that.user);case LoginUnauthenticatedState() when unauthenticated != null:
return unauthenticated();case _:
  return null;

}
}

}

/// @nodoc


class LoginInitialState implements LoginState {
  const LoginInitialState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginInitialState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.initial()';
}


}




/// @nodoc


class LoginLoadingState implements LoginState {
  const LoginLoadingState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.loading()';
}


}




/// @nodoc


class LoginUsersLoadedState implements LoginState {
  const LoginUsersLoadedState(final  List<UserModel> users): _users = users;
  

 final  List<UserModel> _users;
 List<UserModel> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}


/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginUsersLoadedStateCopyWith<LoginUsersLoadedState> get copyWith => _$LoginUsersLoadedStateCopyWithImpl<LoginUsersLoadedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginUsersLoadedState&&const DeepCollectionEquality().equals(other._users, _users));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_users));

@override
String toString() {
  return 'LoginState.usersLoaded(users: $users)';
}


}

/// @nodoc
abstract mixin class $LoginUsersLoadedStateCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory $LoginUsersLoadedStateCopyWith(LoginUsersLoadedState value, $Res Function(LoginUsersLoadedState) _then) = _$LoginUsersLoadedStateCopyWithImpl;
@useResult
$Res call({
 List<UserModel> users
});




}
/// @nodoc
class _$LoginUsersLoadedStateCopyWithImpl<$Res>
    implements $LoginUsersLoadedStateCopyWith<$Res> {
  _$LoginUsersLoadedStateCopyWithImpl(this._self, this._then);

  final LoginUsersLoadedState _self;
  final $Res Function(LoginUsersLoadedState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? users = null,}) {
  return _then(LoginUsersLoadedState(
null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<UserModel>,
  ));
}


}

/// @nodoc


class LoginErrorState implements LoginState {
  const LoginErrorState(this.message);
  

 final  String message;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginErrorStateCopyWith<LoginErrorState> get copyWith => _$LoginErrorStateCopyWithImpl<LoginErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'LoginState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $LoginErrorStateCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory $LoginErrorStateCopyWith(LoginErrorState value, $Res Function(LoginErrorState) _then) = _$LoginErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$LoginErrorStateCopyWithImpl<$Res>
    implements $LoginErrorStateCopyWith<$Res> {
  _$LoginErrorStateCopyWithImpl(this._self, this._then);

  final LoginErrorState _self;
  final $Res Function(LoginErrorState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(LoginErrorState(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoginAuthenticatedState implements LoginState {
  const LoginAuthenticatedState(this.user);
  

 final  UserModel user;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginAuthenticatedStateCopyWith<LoginAuthenticatedState> get copyWith => _$LoginAuthenticatedStateCopyWithImpl<LoginAuthenticatedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginAuthenticatedState&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'LoginState.authenticated(user: $user)';
}


}

/// @nodoc
abstract mixin class $LoginAuthenticatedStateCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory $LoginAuthenticatedStateCopyWith(LoginAuthenticatedState value, $Res Function(LoginAuthenticatedState) _then) = _$LoginAuthenticatedStateCopyWithImpl;
@useResult
$Res call({
 UserModel user
});




}
/// @nodoc
class _$LoginAuthenticatedStateCopyWithImpl<$Res>
    implements $LoginAuthenticatedStateCopyWith<$Res> {
  _$LoginAuthenticatedStateCopyWithImpl(this._self, this._then);

  final LoginAuthenticatedState _self;
  final $Res Function(LoginAuthenticatedState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(LoginAuthenticatedState(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}


}

/// @nodoc


class LoginUnauthenticatedState implements LoginState {
  const LoginUnauthenticatedState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginUnauthenticatedState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.unauthenticated()';
}


}




// dart format on
