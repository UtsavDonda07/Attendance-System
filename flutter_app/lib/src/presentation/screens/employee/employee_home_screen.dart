import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/gps_location_service.dart';
import '../../../core/config/app_config.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/ui_utils.dart';
import '../../../injection.dart';
import '../../widgets/error_view.dart';
import '../history/attendance_history_screen.dart';
import '../login/bloc/login_bloc.dart';
import '../login/login_screen.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/utils/permission_manager.dart';
import 'bloc/employee_home_bloc.dart';

class EmployeeHomeScreen extends StatefulWidget {
  const EmployeeHomeScreen({super.key});

  @override
  State<EmployeeHomeScreen> createState() => _EmployeeHomeScreenState();
}

class _EmployeeHomeScreenState extends State<EmployeeHomeScreen> {
  bool _isResolvingGps = false;
  final TextEditingController _latController = TextEditingController();
  final TextEditingController _lngController = TextEditingController();

  Future<void> _checkPermissionAndPerform(
    BuildContext context,
    Future<void> Function(BuildContext) action,
  ) async {
    await PermissionManager.requestPermission(
      context: context,
      permission: Permission.location,
      title: AppStrings.locationPermission,
      message: AppStrings.locationNeedMessage,
      onStatus: (isGranted) {
        if (isGranted) {
          action(context);
        }
      },
    );
  }

  @override
  void dispose() {
    _latController.dispose();
    _lngController.dispose();
    super.dispose();
  }

  Future<void> _handleCheckIn(BuildContext context) async {
    if (_isResolvingGps) return;

    setState(() => _isResolvingGps = true);
    try {
      double lat, lng;
      if (AppConfig.isDevMode &&
          _latController.text.isNotEmpty &&
          _lngController.text.isNotEmpty) {
        lat = double.parse(_latController.text);
        lng = double.parse(_lngController.text);
      } else {
        final location = await GpsLocationService.getCurrentLocation();
        lat = location.latitude;
        lng = location.longitude;
      }

      if (!mounted) return;

      // Use the context provided from the builder
      context.read<EmployeeHomeBloc>().add(
        EmployeeHomeCheckInEvent(lat: lat, lng: lng),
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
      double lat, lng;
      if (AppConfig.isDevMode &&
          _latController.text.isNotEmpty &&
          _lngController.text.isNotEmpty) {
        lat = double.parse(_latController.text);
        lng = double.parse(_lngController.text);
      } else {
        final location = await GpsLocationService.getCurrentLocation();
        lat = location.latitude;
        lng = location.longitude;
      }

      if (!mounted) return;

      // Use the context provided from the builder
      context.read<EmployeeHomeBloc>().add(
        EmployeeHomeCheckOutEvent(lat: lat, lng: lng),
      );
    } catch (e) {
      _showErrorSnackBar(context, e);
    } finally {
      if (mounted) setState(() => _isResolvingGps = false);
    }
  }

  void _showErrorSnackBar(BuildContext context, Object e) {
    if (!mounted) return;

    String message = '${AppStrings.gpsErrorPrefix}${e.toString()}';
    String actionLabel = AppStrings.retry;
    VoidCallback? onActionPressed;

    if (e is LocationServiceDisabledException) {
      message = AppStrings.locationDisabled;
      actionLabel = AppStrings.actionEnable;
      onActionPressed = () => GpsLocationService.openLocationSettings();
    } else if (e is LocationPermissionDeniedException) {
      message = AppStrings.locationDenied;
      actionLabel = AppStrings.actionGrant;
      onActionPressed = () => _handleCheckIn(context);
    } else if (e is LocationPermissionPermanentlyDeniedException) {
      message = AppStrings.locationPermanentlyDenied;
      actionLabel = AppStrings.actionSettings;
      onActionPressed = () => GpsLocationService.openLocationSettings();
    } else if (e is LocationTimeoutException) {
      message = AppStrings.locationTimeout;
      actionLabel = AppStrings.retry;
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
      create: (context) =>
          sl<EmployeeHomeBloc>()
            ..add(const EmployeeHomeEvent.onFetchTodayStatus()),
      child: Builder(
        builder: (context) {
          return BlocListener<EmployeeHomeBloc, EmployeeHomeState>(
            listener: (context, state) {
              if (state is EmployeeHomeCheckInSuccessState) {
                UIUtils.showErrorSnackBar(
                  context: context,
                  message: AppStrings.checkedInSuccess,
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2),
                );
              } else if (state is EmployeeHomeCheckOutSuccessState) {
                UIUtils.showErrorSnackBar(
                  context: context,
                  message: AppStrings.checkedOutSuccess,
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
              } else if (state is EmployeeHomeErrorState) {
                UIUtils.showErrorSnackBar(
                  context: context,
                  message: state.message,
                  backgroundColor: Colors.red,
                );
              }
            },
            child: Scaffold(
              appBar: AppBar(
                title: const Text(AppStrings.employeeHome),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: () {
                      context.read<LoginBloc>().add(const LoginLogoutEvent());
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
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
                      final todayRecord =
                          state is EmployeeHomeTodayStatusLoadedState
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
                          (state is EmployeeHomeLoadingState &&
                              todayRecord == null)) {
                        return const CircularProgressIndicator();
                      }

                      if (state is EmployeeHomeErrorState && user == null) {
                        return ErrorView(
                          message: state.message,
                          onRetry: () {
                            context.read<EmployeeHomeBloc>().add(
                              const EmployeeHomeEvent.onFetchTodayStatus(),
                            );
                          },
                        );
                      }

                      final isLoading =
                          state is EmployeeHomeLoadingState || _isResolvingGps;

                      return SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (AppConfig.isDevMode) ...[
                              const Text(
                                AppStrings.devModeEnabled,
                                style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              TextField(
                                controller: _latController,
                                decoration: const InputDecoration(
                                  labelText: AppStrings.manualLatitude,
                                  border: OutlineInputBorder(),
                                  hintText: AppStrings.latHint,
                                ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                              ),
                              const SizedBox(height: 8),
                              TextField(
                                controller: _lngController,
                                decoration: const InputDecoration(
                                  labelText: AppStrings.manualLongitude,
                                  border: OutlineInputBorder(),
                                  hintText: AppStrings.lngHint,
                                ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                              ),
                              const SizedBox(height: 24),
                            ],
                            Text(
                              '${AppStrings.welcome}${user?.name ?? ""}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 32),
                            const Text(AppStrings.todayStatus),
                            const SizedBox(height: 8),
                            Text(
                              todayRecord?.status.displayName ??
                                  AppStrings.notCheckedIn,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: todayRecord == null
                                    ? Colors.grey
                                    : Colors.blue,
                              ),
                            ),
                            const SizedBox(height: 48),
                            if (isLoading)
                              const Column(
                                children: [
                                  CircularProgressIndicator(),
                                  SizedBox(height: 16),
                                  Text(AppStrings.resolvingGps),
                                ],
                              )
                            else ...[
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton.icon(
                                  onPressed: todayRecord == null
                                      ? () => _checkPermissionAndPerform(context, _handleCheckIn)
                                      : null,
                                  icon: const Icon(Icons.location_on),
                                  label: const Text(AppStrings.checkIn),
                                ),
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton.icon(
                                  onPressed:
                                      todayRecord != null &&
                                          !todayRecord.isCheckedOut
                                      ? () => _checkPermissionAndPerform(context, _handleCheckOut)
                                      : null,
                                  icon: const Icon(Icons.logout),
                                  label: const Text(AppStrings.checkOut),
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
                                  label: const Text(
                                    AppStrings.attendanceHistory,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
