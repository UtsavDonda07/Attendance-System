import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../domain/models/attendance_model.dart';
import '../../../../domain/repositories/auth_repository.dart';
import '../../../../domain/usecases/attendance/get_history_usecase.dart';

part 'attendance_history_bloc.freezed.dart';
part 'attendance_history_event.dart';
part 'attendance_history_state.dart';

class AttendanceHistoryBloc extends Bloc<AttendanceHistoryEvent, AttendanceHistoryState> {
  final AuthRepository authRepository;
  final GetHistoryUseCase getHistoryUseCase;

  AttendanceHistoryBloc({
    required this.authRepository,
    required this.getHistoryUseCase,
  }) : super(const AttendanceHistoryState.initial()) {
    on<AttendanceHistoryEvent>((event, emit) async {
      final user = await authRepository.getUserSession();
      if (user == null) {
        emit(const AttendanceHistoryState.error('User session not found'));
        return;
      }

      if (event is AttendanceHistoryGetHistoryEvent) {
        final currentState = state;
        List<AttendanceModel> currentHistory = [];
        
        if (currentState is AttendanceHistoryLoadedState && event.page > 1) {
          currentHistory = List.from(currentState.history);
        }

        emit(AttendanceHistoryState.loading(currentHistory: currentHistory));
        
        try {
          final result = await getHistoryUseCase(user.id, page: event.page);
          
          if (event.page == 1) {
            emit(AttendanceHistoryState.loaded(result, hasReachedMax: result.length < 10));
          } else {
            emit(AttendanceHistoryState.loaded(
              currentHistory + result,
              hasReachedMax: result.isEmpty || result.length < 10,
            ));
          }
        } catch (e) {
          emit(AttendanceHistoryState.error(e.toString()));
        }
      }
    });
  }
}
