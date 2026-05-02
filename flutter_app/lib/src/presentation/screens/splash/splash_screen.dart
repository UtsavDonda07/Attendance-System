import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/constants/app_strings.dart';
import '../../../injection.dart';
import '../dashboard/team_dashboard_screen.dart';
import '../employee/employee_home_screen.dart';
import '../login/login_screen.dart';
import '../permission/location_permission_screen.dart';
import 'bloc/splash_bloc.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<SplashBloc>()..add(const SplashCheckSessionEvent()),
      child: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          if (state is SplashUnauthenticatedState) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          } else if (state is SplashAuthenticatedState) {
            if (state.user.isManager) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => const TeamDashboardScreen(),
                ),
              );
            } else {
              _checkLocationPermission(context);
            }
          }
        },
        child: Scaffold(
          backgroundColor: Colors.blue,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  AppStrings.appName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  AppStrings.splashSubTitle,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const SizedBox(height: 40),
                const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _checkLocationPermission(BuildContext context) async {
    final status = await Permission.location.status;
    if (!context.mounted) return;

    if (status.isGranted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const EmployeeHomeScreen(),
        ),
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const LocationPermissionScreen(),
        ),
      );
    }
  }
}
