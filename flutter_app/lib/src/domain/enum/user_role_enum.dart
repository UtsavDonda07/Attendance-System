enum UserRoleEnum { 
  manager, 
  employee;

  static UserRoleEnum fromString(String role) {
    switch (role.toLowerCase()) {
      case 'manager':
        return UserRoleEnum.manager;
      case 'employee':
      default:
        return UserRoleEnum.employee;
    }
  }

  String get value => name;
}
