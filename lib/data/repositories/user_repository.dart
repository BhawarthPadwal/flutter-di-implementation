import 'package:flutter_di_demonstration/core/network/api_client.dart';
import 'package:flutter_di_demonstration/data/models/user_model.dart';

class UserRepository {
  final ApiClient apiClient;

  UserRepository(this.apiClient);

  Future<List<UserModel>> fetchUsers() async {
    final data = await apiClient.getUsers();
    return data.map<UserModel>((e) => UserModel.fromJson(e)).toList();
  }
}
