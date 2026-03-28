import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;

  ApiClient(this.dio);

  Future<List<dynamic>> getUsers() async {
    try {
      final response = await dio.get(
        'https://jsonplaceholder.typicode.com/users',
      );
      return response.data;
    } catch (e) {
      throw Exception("API Error: $e");
    }
  }
}
