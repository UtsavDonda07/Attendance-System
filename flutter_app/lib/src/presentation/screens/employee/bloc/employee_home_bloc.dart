import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/exceptions/app_exceptions.dart';
import '../../../../domain/models/attendance_model.dart';
import '../../../../domain/models/user_model.dart';
import '../../../../domain/repositories/auth_repository.dart';
import '../../../../domain/usecases/attendance/check_in_usecase.dart';
import '../../../../domain/usecases/attendance/check_out_usecase.dart';
import '../../../../domain/usecases/attendance/get_today_usecase.dart';

part 'employee_home_bloc.freezed.dart';
part 'employee_home_event.dart';
part 'employee_home_state.dart';

class EmployeeHomeBloc extends Bloc<EmployeeHomeEvent, EmployeeHomeState> {
  final AuthRepository authRepository;
  final GetTodayUseCase getTodayUseCase;
  final CheckInUseCase checkInUseCase;
  final CheckOutUseCase checkOutUseCase;

  EmployeeHomeBloc({
    required this.authRepository,
    required this.getTodayUseCase,
    required this.checkInUseCase,
    required this.checkOutUseCase,
  }) : super(const EmployeeHomeState.initial()) {
    on<EmployeeHomeEvent>((event, emit) async {
      final user = await authRepository.getUserSession();
      if (user == null) {
        emit(const EmployeeHomeState.error('User session not found'));
        return;
      }

      if (event is EmployeeHomeFetchTodayStatusEvent) {
        emit(const EmployeeHomeState.loading());
        try {
          final result = await getTodayUseCase(user.id);
          emit(EmployeeHomeState.todayStatusLoaded(result, user: user));
        } catch (e) {
          emit(EmployeeHomeState.error(e.toString()));
        }
      }

      if (event is EmployeeHomeCheckInEvent) {
        emit(const EmployeeHomeState.loading());
        try {
          final result = await checkInUseCase(
            userId: user.id,
            lat: event.lat,
            lng: event.lng,
          );
          emit(EmployeeHomeState.checkInSuccess(result, user: user));
        } on GeofenceException catch (e) {
          emit(EmployeeHomeState.geofenceError(e.message));
        } on DuplicateCheckInException catch (e) {
          emit(EmployeeHomeState.duplicateError(e.message));
        } catch (e) {
          emit(EmployeeHomeState.error(e.toString()));
        }
      }

      if (event is EmployeeHomeCheckOutEvent) {
        emit(const EmployeeHomeState.loading());
        try {
          final result = await checkOutUseCase(
            userId: user.id,
            lat: event.lat,
            lng: event.lng,
          );
          emit(EmployeeHomeState.checkOutSuccess(result, user: user));
        } on GeofenceException catch (e) {
          emit(EmployeeHomeState.geofenceError(e.message));
        } catch (e) {
          emit(EmployeeHomeState.error(e.toString()));
        }
      }
    });
  }
}
