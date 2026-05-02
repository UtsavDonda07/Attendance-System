part of 'employee_home_bloc.dart';

@freezed
class EmployeeHomeState with _$EmployeeHomeState {
  const factory EmployeeHomeState.initial() = EmployeeHomeInitialState;
  const factory EmployeeHomeState.loading() = EmployeeHomeLoadingState;
  
  // Today status
  const factory EmployeeHomeState.todayStatusLoaded(AttendanceModel? todayRecord, {required UserModel user}) = EmployeeHomeTodayStatusLoadedState;
  
  // Action success
  const factory EmployeeHomeState.checkInSuccess(AttendanceModel record, {required UserModel user}) = EmployeeHomeCheckInSuccessState;
  const factory EmployeeHomeState.checkOutSuccess(AttendanceModel record, {required UserModel user}) = EmployeeHomeCheckOutSuccessState;
  
  // Specific errors
  const factory EmployeeHomeState.geofenceError(String message) = EmployeeHomeGeofenceErrorState;
  const factory EmployeeHomeState.duplicateError(String message) = EmployeeHomeDuplicateErrorState;
  const factory EmployeeHomeState.gpsDeniedError(String message) = EmployeeHomeGpsDeniedErrorState;
  
  // General error
  const factory EmployeeHomeState.error(String message) = EmployeeHomeErrorState;
}
