import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/constants/app_strings.dart';
import '../dashboard/team_dashboard_screen.dart';
import '../employee/employee_home_screen.dart';
import '../permission/location_permission_screen.dart';
import 'bloc/login_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void initState() {
    super.initState();
    // Load users when screen is initialized
    context.read<LoginBloc>().add(const LoginLoadUsersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is LoginAuthenticatedState) {
          if (state.user.isManager) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                  builder: (context) => const TeamDashboardScreen()),
            );
          } else {
            // Check permission before going to EmployeeHomeScreen
            _checkLocationPermission(context);
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.login),
          centerTitle: true,
        ),
        body: BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            if (state is LoginLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is LoginUsersLoadedState) {
              return ListView.builder(
                itemCount: state.users.length,
                itemBuilder: (context, index) {
                  final user = state.users[index];
                  return ListTile(
                    title: Text(user.name),
                    subtitle: Text(user.role.value.toUpperCase()),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      context.read<LoginBloc>().add(LoginSelectUserEvent(user));
                    },
                  );
                },
              );
            }

            if (state is LoginErrorState) {
              return Center(child: Text('${AppStrings.error}: ${state.message}'));
            }

            return const Center(child: Text(AppStrings.pleaseWait));
          },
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
            builder: (context) => const EmployeeHomeScreen()),
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
            builder: (context) => const LocationPermissionScreen()),
      );
    }
  }
}
