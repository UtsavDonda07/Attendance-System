part of 'login_bloc.dart';

@freezed
abstract class LoginEvent with _$LoginEvent {
  const factory LoginEvent.onLoadUsers() = LoginLoadUsersEvent;

  const factory LoginEvent.onSelectUser(UserModel user) = LoginSelectUserEvent;

  const factory LoginEvent.onCheckSession() = LoginCheckSessionEvent;

  const factory LoginEvent.onLogout() = LoginLogoutEvent;
}
