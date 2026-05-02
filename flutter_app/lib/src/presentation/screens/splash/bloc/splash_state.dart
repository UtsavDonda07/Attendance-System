part of 'splash_bloc.dart';

@freezed
class SplashState with _$SplashState {
  const factory SplashState.initial() = SplashInitialState;
  const factory SplashState.authenticated(UserModel user) = SplashAuthenticatedState;
  const factory SplashState.unauthenticated() = SplashUnauthenticatedState;
}
