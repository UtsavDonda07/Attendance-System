import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/gps_location_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/ui_utils.dart';
import '../../../injection.dart';
import '../history/attendance_history_screen.dart';
import '../login/bloc/login_bloc.dart';
import '../login/login_screen.dart';
import 'bloc/employee_home_bloc.dart';

class EmployeeHomeScreen extends StatefulWidget {
  const EmployeeHomeScreen({super.key});

  @override
  State<EmployeeHomeScreen> createState() => _EmployeeHomeScreenState();
}

class _EmployeeHomeScreenState extends State<EmployeeHomeScreen> {
  bool _isResolvingGps = false;

  Future<void> _handleCheckIn(BuildContext context) async {
    if (_isResolvingGps) return;

    setState(() => _isResolvingGps = true);
    try {
      final location = await GpsLocationService.getCurrentLocation();
      if (!mounted) return;
      
      // Use the context provided from the builder
      context.read<EmployeeHomeBloc>().add(
            EmployeeHomeCheckInEvent(
              lat: location.latitude,
              lng: location.longitude,
            ),
          );
    } catch (e) {
      _showErrorSnackBar(context, e);
    } finally {
      if (mounted) setState(() => _isResolvingGps = false);
    }
  }

  Future<void> _handleCheckOut(BuildContext context) async {
    if (_isResolvingGps) return;

    setState(() => _isResolvingGps = true);
    try {
      final location = await GpsLocationService.getCurrentLocation();
      if (!mounted) return;
      
      // Use the context provided from the builder
      context.read<EmployeeHomeBloc>().add(
            EmployeeHomeCheckOutEvent(
              lat: location.latitude,
              lng: location.longitude,
            ),
          );
    } catch (e) {
      _showErrorSnackBar(context, e);
    } finally {
      if (mounted) setState(() => _isResolvingGps = false);
    }
  }

  void _showErrorSnackBar(BuildContext context, Object e) {
    if (!mounted) return;

    String message = 'GPS Error: ${e.toString()}';
    String actionLabel = 'Retry';
    VoidCallback? onActionPressed;

    if (e is LocationServiceDisabledException) {
      message = 'Location services are disabled. Please enable GPS.';
      actionLabel = 'Enable';
      onActionPressed = () => GpsLocationService.openLocationSettings();
    } else if (e is LocationPermissionDeniedException) {
      message = 'Location permission is denied. We need it to check-in.';
      actionLabel = 'Grant';
      onActionPressed = () => _handleCheckIn(context);
    } else if (e is LocationPermissionPermanentlyDeniedException) {
      message = 'Location permission is permanently denied. Please enable it in settings.';
      actionLabel = 'Settings';
      onActionPressed = () => GpsLocationService.openLocationSettings();
    } else if (e is LocationTimeoutException) {
      message = 'GPS location fetch timed out. Please try again.';
      actionLabel = 'Retry';
      onActionPressed = () => _handleCheckIn(context);
    }

    UIUtils.showErrorSnackBar(
      context: context,
      message: message,
      onRetry: onActionPressed,
      retryLabel: actionLabel,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<EmployeeHomeBloc>()
        ..add(const EmployeeHomeEvent.onFetchTodayStatus()),
      child: Builder(
        builder: (context) {
          return BlocListener<EmployeeHomeBloc, EmployeeHomeState>(
            listener: (context, state) {
              if (state is EmployeeHomeCheckInSuccessState) {
                UIUtils.showErrorSnackBar(
                  context: context,
                  message: 'Checked In Successfully',
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2),
                );
              } else if (state is EmployeeHomeCheckOutSuccessState) {
                UIUtils.showErrorSnackBar(
                  context: context,
                  message: 'Checked Out Successfully',
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2),
                );
              } else if (state is EmployeeHomeGeofenceErrorState) {
                UIUtils.showErrorSnackBar(
                  context: context,
                  message: state.message,
                  backgroundColor: Colors.red,
                );
              } else if (state is EmployeeHomeDuplicateErrorState) {
                UIUtils.showErrorSnackBar(
                  context: context,
                  message: state.message,
                  backgroundColor: Colors.orange,
                );
              }
            },
            child: Scaffold(
              appBar: AppBar(
                title: const Text('Employee Home'),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: () {
                      context.read<LoginBloc>().add(const LoginLogoutEvent());
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                            builder: (context) => const LoginScreen()),
                      );
                    },
                  ),
                ],
              ),
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: BlocBuilder<EmployeeHomeBloc, EmployeeHomeState>(
                    builder: (context, state) {
                      final todayRecord = state is EmployeeHomeTodayStatusLoadedState
                          ? state.todayRecord
                          : (state is EmployeeHomeCheckInSuccessState
                              ? state.record
                              : (state is EmployeeHomeCheckOutSuccessState
                                  ? state.record
                                  : null));

                      final user = state is EmployeeHomeTodayStatusLoadedState
                          ? state.user
                          : (state is EmployeeHomeCheckInSuccessState
                              ? state.user
                              : (state is EmployeeHomeCheckOutSuccessState
                                  ? state.user
                                  : null));

                      if (state is EmployeeHomeInitialState ||
                          (state is EmployeeHomeLoadingState && todayRecord == null)) {
                        return const CircularProgressIndicator();
                      }

                      if (state is EmployeeHomeErrorState && user == null) {
                        return Text('Error: ${state.message}');
                      }

                      final isLoading = state is EmployeeHomeLoadingState || _isResolvingGps;

                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Welcome, ${user?.name ?? ""}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 32),
                          const Text('Today\'s Status:'),
                          const SizedBox(height: 8),
                          Text(
                            StatusHelper.getCheckinStatus(
                              todayRecord?.status.value,
                            ),
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color:
                                  todayRecord == null ? Colors.grey : Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 48),
                          if (isLoading)
                            const Column(
                              children: [
                                CircularProgressIndicator(),
                                SizedBox(height: 16),
                                Text('Resolving GPS...'),
                              ],
                            )
                          else ...[
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton.icon(
                                onPressed: todayRecord == null
                                    ? () => _handleCheckIn(context)
                                    : null,
                                icon: const Icon(Icons.location_on),
                                label: const Text('Check In'),
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton.icon(
                                onPressed: todayRecord != null &&
                                        !todayRecord.isCheckedOut
                                    ? () => _handleCheckOut(context)
                                    : null,
                                icon: const Icon(Icons.logout),
                                label: const Text('Check Out'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const AttendanceHistoryScreen(),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.history),
                                label: const Text('Attendance History'),
                              ),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        }
      ),
    );
  }
}
