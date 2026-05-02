part of 'employee_home_bloc.dart';

@freezed
abstract class  EmployeeHomeEvent with _$EmployeeHomeEvent {
  const factory EmployeeHomeEvent.onFetchTodayStatus() = EmployeeHomeFetchTodayStatusEvent;
  const factory EmployeeHomeEvent.onCheckIn({
    required double lat,
    required double lng,
  }) = EmployeeHomeCheckInEvent;
  const factory EmployeeHomeEvent.onCheckOut({
    required double lat,
    required double lng,
  }) = EmployeeHomeCheckOutEvent;
}
