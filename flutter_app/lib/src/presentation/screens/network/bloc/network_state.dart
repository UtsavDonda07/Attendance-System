part of 'network_bloc.dart';

@freezed
class NetworkState with _$NetworkState {
  const factory NetworkState.connectInitial() = _ConnectInitial;

  const factory NetworkState.connectionSuccess() = ConnectionSuccess;

  const factory NetworkState.connectionFailure() = ConnectionFailure;
}
