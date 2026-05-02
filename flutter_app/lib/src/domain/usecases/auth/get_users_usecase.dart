import '../../models/user_model.dart';
import '../../repositories/auth_repository.dart';

class GetUsersUseCase {
  final AuthRepository repository;

  GetUsersUseCase(this.repository);

  Future<List<UserModel>> call() async {
    return await repository.getUsers();
  }
}
