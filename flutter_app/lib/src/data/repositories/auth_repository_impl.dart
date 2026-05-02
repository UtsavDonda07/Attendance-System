import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/user_model.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/remote/api_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiService apiService;
  final SharedPreferences sharedPreferences;

  static const String _userKey = 'user_session';

  AuthRepositoryImpl({
    required this.apiService,
    required this.sharedPreferences,
  });

  @override
  Future<List<UserModel>> getUsers() async {
    return apiService.getCollectionData(
      endpoint: '/users',
      converter: (json) => UserModel.fromJson(json),
    );
  }

  @override
  Future<void> saveUserSession(UserModel user) async {
    await sharedPreferences.setString(_userKey, jsonEncode(user.toJson()));
  }

  @override
  Future<UserModel?> getUserSession() async {
    final userJson = sharedPreferences.getString(_userKey);
    if (userJson != null) {
      return UserModel.fromJson(jsonDecode(userJson) as Map<String, dynamic>);
    }
    return null;
  }

  @override
  Future<void> logout() async {
    await sharedPreferences.remove(_userKey);
  }
}
