part of 'network_bloc.dart';

@freezed
abstract class NetworkEvent with _$NetworkEvent {
  const factory NetworkEvent.onListenConnection() = ListenConnectionEvent;

  const factory NetworkEvent.onConnectionChanged(NetworkState networkState) =
      ConnectionChanged;
}
