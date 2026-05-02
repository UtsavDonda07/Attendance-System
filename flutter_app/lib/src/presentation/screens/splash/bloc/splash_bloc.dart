import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../domain/models/user_model.dart';
import '../../../../domain/repositories/auth_repository.dart';

part 'splash_bloc.freezed.dart';
part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final AuthRepository authRepository;

  SplashBloc({required this.authRepository}) : super(const SplashState.initial()) {
    on<SplashEvent>((event, emit) async {
      if (event is SplashCheckSessionEvent) {
        // Simulate splash delay
        await Future.delayed(const Duration(seconds: 2));
        
        final user = await authRepository.getUserSession();
        if (user != null) {
          emit(SplashState.authenticated(user));
        } else {
          emit(const SplashState.unauthenticated());
        }
      }
    });
  }
}
