part of 'team_dashboard_bloc.dart';

@freezed
class TeamDashboardState with _$TeamDashboardState {
  const factory TeamDashboardState.initial() = TeamDashboardInitialState;
  const factory TeamDashboardState.loading() = TeamDashboardLoadingState;
  const factory TeamDashboardState.loaded(List<TeamAttendanceModel> teamAttendance, {required UserModel user}) = TeamDashboardLoadedState;
  const factory TeamDashboardState.error(String message) = TeamDashboardErrorState;
}
