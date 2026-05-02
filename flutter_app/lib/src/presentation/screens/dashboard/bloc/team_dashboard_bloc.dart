import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../domain/models/attendance_model.dart';
import '../../../../domain/models/user_model.dart';
import '../../../../domain/repositories/auth_repository.dart';
import '../../../../domain/usecases/attendance/get_team_usecase.dart';

part 'team_dashboard_bloc.freezed.dart';
part 'team_dashboard_event.dart';
part 'team_dashboard_state.dart';

class TeamDashboardBloc extends Bloc<TeamDashboardEvent, TeamDashboardState> {
  final AuthRepository authRepository;
  final GetTeamUseCase getTeamUseCase;

  TeamDashboardBloc({
    required this.authRepository,
    required this.getTeamUseCase,
  }) : super(const TeamDashboardState.initial()) {
    on<TeamDashboardEvent>((event, emit) async {
      final user = await authRepository.getUserSession();
      if (user == null) {
        emit(const TeamDashboardState.error('Manager session not found'));
        return;
      }

      if (event is TeamDashboardGetTeamAttendanceEvent) {
        emit(const TeamDashboardState.loading());
        try {
          final result = await getTeamUseCase(user.id);
          emit(TeamDashboardState.loaded(result, user: user));
        } catch (e) {
          emit(TeamDashboardState.error(e.toString()));
        }
      }
    });
  }
}
