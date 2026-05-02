import '../enum/user_role_enum.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final UserRoleEnum role;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: UserRoleEnum.fromString(json['role'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role.value,
    };
  }

  bool get isManager => role == UserRoleEnum.manager;
  bool get isEmployee => role == UserRoleEnum.employee;
}
