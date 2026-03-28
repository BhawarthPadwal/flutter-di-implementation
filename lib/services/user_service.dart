import 'package:flutter_di_demonstration/domain/user_repository.dart';

class UserService {
  final UserRepository repository;
  UserService(this.repository);

  String getUserName() {
    return repository.getUser();
  }
}
