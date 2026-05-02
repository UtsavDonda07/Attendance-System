import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../domain/models/user_model.dart';
import '../../../../domain/repositories/auth_repository.dart';
import '../../../../domain/usecases/auth/get_users_usecase.dart';

part 'login_bloc.freezed.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final GetUsersUseCase getUsersUseCase;
  final AuthRepository authRepository;

  LoginBloc({
    required this.getUsersUseCase,
    required this.authRepository,
  }) : super(const LoginState.initial()) {
    on<LoginEvent>((event, emit) async {
      if (event is LoginLoadUsersEvent) {
        emit(const LoginState.loading());
        try {
          final users = await getUsersUseCase();
          emit(LoginState.usersLoaded(users));
        } catch (e) {
          emit(LoginState.error(e.toString()));
        }
      }

      if (event is LoginSelectUserEvent) {
        emit(const LoginState.loading());
        try {
          await authRepository.saveUserSession(event.user);
          emit(LoginState.authenticated(event.user));
        } catch (e) {
          emit(LoginState.error(e.toString()));
        }
      }

      if (event is LoginCheckSessionEvent) {
        final user = await authRepository.getUserSession();
        if (user != null) {
          emit(LoginState.authenticated(user));
        } else {
          emit(const LoginState.unauthenticated());
        }
      }

      if (event is LoginLogoutEvent) {
        await authRepository.logout();
        emit(const LoginState.unauthenticated());
      }
    });
  }
}
