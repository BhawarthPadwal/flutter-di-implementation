import 'package:flutter_di_demonstration/core/network/api_client.dart';
import 'package:flutter_di_demonstration/data/repositories/user_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// Mock API
class MockApiClient extends Mock implements ApiClient {}

void main() {
  late UserRepository repository;
  late MockApiClient mockApi;

  setUp(() {
    mockApi = MockApiClient();
    repository = UserRepository(mockApi);
  });

  test("should return parsed users", () async {
    // Arrange
    final fakeJson = [
      {"id": 1, "name": "John", "email": "john@mail.com"}
    ];

    when(() => mockApi.getUsers())
        .thenAnswer((_) async => fakeJson);

    // Act
    final result = await repository.fetchUsers();

    // Assert
    expect(result.first.name, "John");
  });
}