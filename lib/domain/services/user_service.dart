import 'package:flutter_di_demonstration/data/models/user_model.dart';
import 'package:flutter_di_demonstration/data/repositories/user_repository.dart';

class UserService {
  final UserRepository repository;
  UserService(this.repository);

  Future<List<UserModel>> getUsers() async {
    return await repository.fetchUsers();
  }
}
