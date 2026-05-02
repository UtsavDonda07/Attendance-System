// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'splash_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SplashEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashEvent()';
}


}

/// @nodoc
class $SplashEventCopyWith<$Res>  {
$SplashEventCopyWith(SplashEvent _, $Res Function(SplashEvent) __);
}


/// Adds pattern-matching-related methods to [SplashEvent].
extension SplashEventPatterns on SplashEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SplashCheckSessionEvent value)?  onCheckSession,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SplashCheckSessionEvent() when onCheckSession != null:
return onCheckSession(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SplashCheckSessionEvent value)  onCheckSession,}){
final _that = this;
switch (_that) {
case SplashCheckSessionEvent():
return onCheckSession(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SplashCheckSessionEvent value)?  onCheckSession,}){
final _that = this;
switch (_that) {
case SplashCheckSessionEvent() when onCheckSession != null:
return onCheckSession(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onCheckSession,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SplashCheckSessionEvent() when onCheckSession != null:
return onCheckSession();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onCheckSession,}) {final _that = this;
switch (_that) {
case SplashCheckSessionEvent():
return onCheckSession();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onCheckSession,}) {final _that = this;
switch (_that) {
case SplashCheckSessionEvent() when onCheckSession != null:
return onCheckSession();case _:
  return null;

}
}

}

/// @nodoc


class SplashCheckSessionEvent implements SplashEvent {
  const SplashCheckSessionEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashCheckSessionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashEvent.onCheckSession()';
}


}




/// @nodoc
mixin _$SplashState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState()';
}


}

/// @nodoc
class $SplashStateCopyWith<$Res>  {
$SplashStateCopyWith(SplashState _, $Res Function(SplashState) __);
}


/// Adds pattern-matching-related methods to [SplashState].
extension SplashStatePatterns on SplashState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SplashInitialState value)?  initial,TResult Function( SplashAuthenticatedState value)?  authenticated,TResult Function( SplashUnauthenticatedState value)?  unauthenticated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SplashInitialState() when initial != null:
return initial(_that);case SplashAuthenticatedState() when authenticated != null:
return authenticated(_that);case SplashUnauthenticatedState() when unauthenticated != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SplashInitialState value)  initial,required TResult Function( SplashAuthenticatedState value)  authenticated,required TResult Function( SplashUnauthenticatedState value)  unauthenticated,}){
final _that = this;
switch (_that) {
case SplashInitialState():
return initial(_that);case SplashAuthenticatedState():
return authenticated(_that);case SplashUnauthenticatedState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SplashInitialState value)?  initial,TResult? Function( SplashAuthenticatedState value)?  authenticated,TResult? Function( SplashUnauthenticatedState value)?  unauthenticated,}){
final _that = this;
switch (_that) {
case SplashInitialState() when initial != null:
return initial(_that);case SplashAuthenticatedState() when authenticated != null:
return authenticated(_that);case SplashUnauthenticatedState() when unauthenticated != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( UserModel user)?  authenticated,TResult Function()?  unauthenticated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SplashInitialState() when initial != null:
return initial();case SplashAuthenticatedState() when authenticated != null:
return authenticated(_that.user);case SplashUnauthenticatedState() when unauthenticated != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( UserModel user)  authenticated,required TResult Function()  unauthenticated,}) {final _that = this;
switch (_that) {
case SplashInitialState():
return initial();case SplashAuthenticatedState():
return authenticated(_that.user);case SplashUnauthenticatedState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( UserModel user)?  authenticated,TResult? Function()?  unauthenticated,}) {final _that = this;
switch (_that) {
case SplashInitialState() when initial != null:
return initial();case SplashAuthenticatedState() when authenticated != null:
return authenticated(_that.user);case SplashUnauthenticatedState() when unauthenticated != null:
return unauthenticated();case _:
  return null;

}
}

}

/// @nodoc


class SplashInitialState implements SplashState {
  const SplashInitialState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashInitialState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState.initial()';
}


}




/// @nodoc


class SplashAuthenticatedState implements SplashState {
  const SplashAuthenticatedState(this.user);
  

 final  UserModel user;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplashAuthenticatedStateCopyWith<SplashAuthenticatedState> get copyWith => _$SplashAuthenticatedStateCopyWithImpl<SplashAuthenticatedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashAuthenticatedState&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'SplashState.authenticated(user: $user)';
}


}

/// @nodoc
abstract mixin class $SplashAuthenticatedStateCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory $SplashAuthenticatedStateCopyWith(SplashAuthenticatedState value, $Res Function(SplashAuthenticatedState) _then) = _$SplashAuthenticatedStateCopyWithImpl;
@useResult
$Res call({
 UserModel user
});




}
/// @nodoc
class _$SplashAuthenticatedStateCopyWithImpl<$Res>
    implements $SplashAuthenticatedStateCopyWith<$Res> {
  _$SplashAuthenticatedStateCopyWithImpl(this._self, this._then);

  final SplashAuthenticatedState _self;
  final $Res Function(SplashAuthenticatedState) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(SplashAuthenticatedState(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}


}

/// @nodoc


class SplashUnauthenticatedState implements SplashState {
  const SplashUnauthenticatedState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashUnauthenticatedState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState.unauthenticated()';
}


}




// dart format on
