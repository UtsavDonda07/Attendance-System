import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/network_bloc.dart';

class NetworkScreen extends StatelessWidget {
  final Widget child;

  const NetworkScreen({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      child,
      BlocBuilder<NetworkBloc, NetworkState>(
        builder: (context, state) {
          if (state is ConnectionFailure) {
            return PopScope(
              canPop: false,
              child: _buildNoInternetWidget(context),
            );
          }
          return const SizedBox.shrink();
        },
      )
    ]);
  }

  Widget _buildNoInternetWidget(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off, size: 64, color: Colors.grey),
            const SizedBox(height: 24),
            const Text(
              'Oops!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Internet not available.\nPlease check your connection.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
