import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/data_sources/remote/api_service.dart';
import 'data/repositories/attendance_repository_impl.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'domain/repositories/attendance_repository.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/usecases/attendance/check_in_usecase.dart';
import 'domain/usecases/attendance/check_out_usecase.dart';
import 'domain/usecases/attendance/get_history_usecase.dart';
import 'domain/usecases/attendance/get_team_usecase.dart';
import 'domain/usecases/attendance/get_today_usecase.dart';
import 'domain/usecases/auth/get_users_usecase.dart';
import 'presentation/screens/dashboard/bloc/team_dashboard_bloc.dart';
import 'presentation/screens/employee/bloc/employee_home_bloc.dart';
import 'presentation/screens/history/bloc/attendance_history_bloc.dart';
import 'presentation/screens/login/bloc/login_bloc.dart';
import 'presentation/screens/network/bloc/network_bloc.dart';
import 'presentation/screens/splash/bloc/splash_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  sl.registerLazySingleton(() {
    // 💡 CONNECTION TIP:
    // 1. Android Emulator: Use 'http://10.0.2.2:3000/api'
    // 2. iOS Simulator / Web / Desktop: Use 'http://localhost:3000/api'
    // 3. Physical Device: Use your machine's LOCAL IP (e.g., 'http://192.168.1.5:3000/api')

    String baseUrl = 'http://localhost:3000/api';

    // Auto-detect Android Emulator
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      baseUrl = 'http://10.212.164.49:3000/api';
    }

    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    // Add logging for debugging
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (obj) => print('DIO: $obj'),
      ),
    );

    return dio;
  });

  // Data Sources
  sl.registerLazySingleton<ApiService>(() => ApiService(sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(apiService: sl(), sharedPreferences: sl()),
  );

  sl.registerLazySingleton<AttendanceRepository>(
    () => AttendanceRepositoryImpl(apiService: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetUsersUseCase(sl()));
  sl.registerLazySingleton(() => CheckInUseCase(sl()));
  sl.registerLazySingleton(() => CheckOutUseCase(sl()));
  sl.registerLazySingleton(() => GetTodayUseCase(sl()));
  sl.registerLazySingleton(() => GetHistoryUseCase(sl()));
  sl.registerLazySingleton(() => GetTeamUseCase(sl()));

  // Blocs
  sl.registerFactory(
    () => LoginBloc(getUsersUseCase: sl(), authRepository: sl()),
  );

  sl.registerFactory(
    () => EmployeeHomeBloc(
      authRepository: sl(),
      getTodayUseCase: sl(),
      checkInUseCase: sl(),
      checkOutUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => TeamDashboardBloc(
      authRepository: sl(),
      getTeamUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => AttendanceHistoryBloc(
      authRepository: sl(),
      getHistoryUseCase: sl(),
    ),
  );

  sl.registerFactory(() => NetworkBloc());

  sl.registerFactory(() => SplashBloc(authRepository: sl()));
}
