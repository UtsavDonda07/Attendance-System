part of 'team_dashboard_bloc.dart';

@freezed
abstract class  TeamDashboardEvent with _$TeamDashboardEvent {
  const factory TeamDashboardEvent.onGetTeamAttendance() = TeamDashboardGetTeamAttendanceEvent;
}
