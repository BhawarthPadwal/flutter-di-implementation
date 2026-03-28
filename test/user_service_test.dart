import 'package:flutter_di_demonstration/data/models/user_model.dart';
import 'package:flutter_di_demonstration/data/repositories/user_repository.dart';
import 'package:flutter_di_demonstration/domain/services/user_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late UserService userService;
  late MockUserRepository mockUserRepository;

  setUp(() {
    mockUserRepository = MockUserRepository();
    userService = UserService(mockUserRepository);
  });

  test("should return list of users", () async {
    // Arrange
    final fakeUsers = [
      UserModel(id: 1, name: 'Bhawarth', email: 'test@mail.com'),
    ];

    when(() => mockUserRepository.fetchUsers())
        .thenAnswer((_) async => fakeUsers);

    // Act
    final result = await userService.getUsers();

    // Assert
    expect(result, fakeUsers);
    verify(() => mockUserRepository.fetchUsers()).called(1);
  });
}