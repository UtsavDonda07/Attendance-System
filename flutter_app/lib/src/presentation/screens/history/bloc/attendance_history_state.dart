part of 'attendance_history_bloc.dart';

@freezed
class AttendanceHistoryState with _$AttendanceHistoryState {
  const factory AttendanceHistoryState.initial() = AttendanceHistoryInitialState;
  const factory AttendanceHistoryState.loading({@Default([]) List<AttendanceModel> currentHistory}) = AttendanceHistoryLoadingState;
  const factory AttendanceHistoryState.loaded(List<AttendanceModel> history, {required bool hasReachedMax}) = AttendanceHistoryLoadedState;
  const factory AttendanceHistoryState.error(String message) = AttendanceHistoryErrorState;
}
