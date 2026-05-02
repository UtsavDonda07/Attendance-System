import 'dart:async';
import 'dart:developer' as developer;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';


part 'network_bloc.freezed.dart';
part 'network_event.dart';
part 'network_state.dart';

class NetworkBloc extends Bloc<NetworkEvent, NetworkState> {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  NetworkBloc()
      : super(const NetworkState.connectInitial()) {
    on<NetworkEvent>((event, emit) async {
      if (event is ListenConnectionEvent) {
        try {
          final result = await _connectivity.checkConnectivity();
          add(ConnectionChanged(result.contains(ConnectivityResult.none)
              ? const NetworkState.connectionFailure()
              : const NetworkState.connectionSuccess()));
        } on PlatformException catch (e) {
          developer.log("Couldn't check connectivity status", error: e);
          return;
        }

        _connectivitySubscription =
            _connectivity.onConnectivityChanged.listen((status) async {

          add(ConnectionChanged(status.contains(ConnectivityResult.none)
              ? const NetworkState.connectionFailure()
              : const NetworkState.connectionSuccess()));
        });
      }
      if (event is ConnectionChanged) emit(event.networkState);
    });
  }

  @override
  Future<void> close() {
    _connectivitySubscription.cancel();
    return super.close();
  }
}
