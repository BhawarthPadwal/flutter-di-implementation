import 'package:flutter_di_demonstration/data/api_service.dart';

class UserRepository {
  final ApiService apiService;

  UserRepository(this.apiService);

  String getUser() {
    return apiService.fetchUserData();
  }
}
