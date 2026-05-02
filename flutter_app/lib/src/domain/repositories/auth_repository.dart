import '../models/user_model.dart';

abstract class AuthRepository {
  Future<List<UserModel>> getUsers();
  Future<void> saveUserSession(UserModel user);
  Future<UserModel?> getUserSession();
  Future<void> logout();
}
