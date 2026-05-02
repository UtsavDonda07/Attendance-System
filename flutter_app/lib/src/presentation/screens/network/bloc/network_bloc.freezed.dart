// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NetworkEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NetworkEvent()';
}


}

/// @nodoc
class $NetworkEventCopyWith<$Res>  {
$NetworkEventCopyWith(NetworkEvent _, $Res Function(NetworkEvent) __);
}


/// Adds pattern-matching-related methods to [NetworkEvent].
extension NetworkEventPatterns on NetworkEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ListenConnectionEvent value)?  onListenConnection,TResult Function( ConnectionChanged value)?  onConnectionChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ListenConnectionEvent() when onListenConnection != null:
return onListenConnection(_that);case ConnectionChanged() when onConnectionChanged != null:
return onConnectionChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ListenConnectionEvent value)  onListenConnection,required TResult Function( ConnectionChanged value)  onConnectionChanged,}){
final _that = this;
switch (_that) {
case ListenConnectionEvent():
return onListenConnection(_that);case ConnectionChanged():
return onConnectionChanged(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ListenConnectionEvent value)?  onListenConnection,TResult? Function( ConnectionChanged value)?  onConnectionChanged,}){
final _that = this;
switch (_that) {
case ListenConnectionEvent() when onListenConnection != null:
return onListenConnection(_that);case ConnectionChanged() when onConnectionChanged != null:
return onConnectionChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  onListenConnection,TResult Function( NetworkState networkState)?  onConnectionChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ListenConnectionEvent() when onListenConnection != null:
return onListenConnection();case ConnectionChanged() when onConnectionChanged != null:
return onConnectionChanged(_that.networkState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  onListenConnection,required TResult Function( NetworkState networkState)  onConnectionChanged,}) {final _that = this;
switch (_that) {
case ListenConnectionEvent():
return onListenConnection();case ConnectionChanged():
return onConnectionChanged(_that.networkState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  onListenConnection,TResult? Function( NetworkState networkState)?  onConnectionChanged,}) {final _that = this;
switch (_that) {
case ListenConnectionEvent() when onListenConnection != null:
return onListenConnection();case ConnectionChanged() when onConnectionChanged != null:
return onConnectionChanged(_that.networkState);case _:
  return null;

}
}

}

/// @nodoc


class ListenConnectionEvent implements NetworkEvent {
  const ListenConnectionEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenConnectionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NetworkEvent.onListenConnection()';
}


}




/// @nodoc


class ConnectionChanged implements NetworkEvent {
  const ConnectionChanged(this.networkState);
  

 final  NetworkState networkState;

/// Create a copy of NetworkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionChangedCopyWith<ConnectionChanged> get copyWith => _$ConnectionChangedCopyWithImpl<ConnectionChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionChanged&&(identical(other.networkState, networkState) || other.networkState == networkState));
}


@override
int get hashCode => Object.hash(runtimeType,networkState);

@override
String toString() {
  return 'NetworkEvent.onConnectionChanged(networkState: $networkState)';
}


}

/// @nodoc
abstract mixin class $ConnectionChangedCopyWith<$Res> implements $NetworkEventCopyWith<$Res> {
  factory $ConnectionChangedCopyWith(ConnectionChanged value, $Res Function(ConnectionChanged) _then) = _$ConnectionChangedCopyWithImpl;
@useResult
$Res call({
 NetworkState networkState
});


$NetworkStateCopyWith<$Res> get networkState;

}
/// @nodoc
class _$ConnectionChangedCopyWithImpl<$Res>
    implements $ConnectionChangedCopyWith<$Res> {
  _$ConnectionChangedCopyWithImpl(this._self, this._then);

  final ConnectionChanged _self;
  final $Res Function(ConnectionChanged) _then;

/// Create a copy of NetworkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? networkState = null,}) {
  return _then(ConnectionChanged(
null == networkState ? _self.networkState : networkState // ignore: cast_nullable_to_non_nullable
as NetworkState,
  ));
}

/// Create a copy of NetworkEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkStateCopyWith<$Res> get networkState {
  
  return $NetworkStateCopyWith<$Res>(_self.networkState, (value) {
    return _then(_self.copyWith(networkState: value));
  });
}
}

/// @nodoc
mixin _$NetworkState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NetworkState()';
}


}

/// @nodoc
class $NetworkStateCopyWith<$Res>  {
$NetworkStateCopyWith(NetworkState _, $Res Function(NetworkState) __);
}


/// Adds pattern-matching-related methods to [NetworkState].
extension NetworkStatePatterns on NetworkState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ConnectInitial value)?  connectInitial,TResult Function( ConnectionSuccess value)?  connectionSuccess,TResult Function( ConnectionFailure value)?  connectionFailure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectInitial() when connectInitial != null:
return connectInitial(_that);case ConnectionSuccess() when connectionSuccess != null:
return connectionSuccess(_that);case ConnectionFailure() when connectionFailure != null:
return connectionFailure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ConnectInitial value)  connectInitial,required TResult Function( ConnectionSuccess value)  connectionSuccess,required TResult Function( ConnectionFailure value)  connectionFailure,}){
final _that = this;
switch (_that) {
case _ConnectInitial():
return connectInitial(_that);case ConnectionSuccess():
return connectionSuccess(_that);case ConnectionFailure():
return connectionFailure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ConnectInitial value)?  connectInitial,TResult? Function( ConnectionSuccess value)?  connectionSuccess,TResult? Function( ConnectionFailure value)?  connectionFailure,}){
final _that = this;
switch (_that) {
case _ConnectInitial() when connectInitial != null:
return connectInitial(_that);case ConnectionSuccess() when connectionSuccess != null:
return connectionSuccess(_that);case ConnectionFailure() when connectionFailure != null:
return connectionFailure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  connectInitial,TResult Function()?  connectionSuccess,TResult Function()?  connectionFailure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectInitial() when connectInitial != null:
return connectInitial();case ConnectionSuccess() when connectionSuccess != null:
return connectionSuccess();case ConnectionFailure() when connectionFailure != null:
return connectionFailure();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  connectInitial,required TResult Function()  connectionSuccess,required TResult Function()  connectionFailure,}) {final _that = this;
switch (_that) {
case _ConnectInitial():
return connectInitial();case ConnectionSuccess():
return connectionSuccess();case ConnectionFailure():
return connectionFailure();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  connectInitial,TResult? Function()?  connectionSuccess,TResult? Function()?  connectionFailure,}) {final _that = this;
switch (_that) {
case _ConnectInitial() when connectInitial != null:
return connectInitial();case ConnectionSuccess() when connectionSuccess != null:
return connectionSuccess();case ConnectionFailure() when connectionFailure != null:
return connectionFailure();case _:
  return null;

}
}

}

/// @nodoc


class _ConnectInitial implements NetworkState {
  const _ConnectInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NetworkState.connectInitial()';
}


}




/// @nodoc


class ConnectionSuccess implements NetworkState {
  const ConnectionSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NetworkState.connectionSuccess()';
}


}




/// @nodoc


class ConnectionFailure implements NetworkState {
  const ConnectionFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NetworkState.connectionFailure()';
}


}




// dart format on
