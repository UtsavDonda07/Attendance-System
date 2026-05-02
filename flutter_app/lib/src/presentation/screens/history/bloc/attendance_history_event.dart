part of 'attendance_history_bloc.dart';

@freezed
abstract class AttendanceHistoryEvent with _$AttendanceHistoryEvent {
  const factory AttendanceHistoryEvent.onGetHistory({@Default(1) int page}) =
      AttendanceHistoryGetHistoryEvent;
}
