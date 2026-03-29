# Flutter DI Demonstration

A comprehensive demonstration of **Dependency Injection (DI)** patterns in Flutter using the `get_it` service locator. This project showcases best practices for implementing scalable, testable, and maintainable Flutter applications following **Clean Architecture** principles.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Architecture](#architecture)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Project Structure](#project-structure)
- [Key Concepts](#key-concepts)
- [Dependencies](#dependencies)
- [Running Tests](#running-tests)
- [Usage Example](#usage-example)
- [Contributing](#contributing)
- [License](#license)

## 🎯 Overview

This project demonstrates how to implement **Dependency Injection (DI)** in Flutter using the popular `get_it` package. It provides a practical example of how DI can improve code organization, testability, and maintainability by decoupling business logic from UI components.

The project implements a user management system that fetches user data from a remote API and presents it through a clean, organized architecture.

## ✨ Features

- **Service Locator Pattern**: Implementation of DI using `get_it` for easy service management
- **Clean Architecture**: Separation of concerns with distinct layers (Presentation, Domain, Data, Core)
- **Network Communication**: API integration using the `dio` HTTP client
- **Repository Pattern**: Data abstraction layer for seamless data source management
- **Comprehensive Testing**: Unit tests demonstrating how DI improves testability with mock objects
- **Scalable Structure**: Easy to extend and maintain as the project grows
- **Type-Safe Dependency Resolution**: Leverage Dart's strong typing system

## 🏗️ Architecture

This project follows the **Clean Architecture** pattern with four distinct layers:

```
┌─────────────────────────────────────┐
│     Presentation Layer              │
│  (UI, Widgets, State Management)    │
└────────────┬────────────────────────┘
             │
┌────────────▼────────────────────────┐
│      Domain Layer                   │
│  (Business Logic, Use Cases)        │
└────────────┬────────────────────────┘
             │
┌────────────▼────────────────────────┐
│       Data Layer                    │
│  (Repositories, Models)             │
└────────────┬────────────────────────┘
             │
┌────────────▼────────────────────────┐
│       Core Layer                    │
│  (DI Setup, Network, Utilities)     │
└─────────────────────────────────────┘
```

**Layer Responsibilities:**

- **Presentation**: UI components and screen logic
- **Domain**: Business rules and service interfaces (independent of frameworks)
- **Data**: Data access implementations, repositories, and data models
- **Core**: Framework setup, networking, and dependency injection configuration

## 📋 Prerequisites

- **Flutter**: Version 3.10.4 or higher
- **Dart**: Version 3.10.4 or higher
- **Basic knowledge** of:
  - Flutter and Dart fundamentals
  - Service Locator pattern / Dependency Injection
  - RESTful APIs and HTTP requests

## 🚀 Installation & Setup

### 1. Clone the Repository

```bash
git clone <repository-url>
cd flutter_di_demonstration
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run the App

```bash
flutter run
```

For a specific platform:

```bash
flutter run -d windows    # Windows
flutter run -d macos      # macOS
flutter run -d linux      # Linux
flutter run -d chrome     # Web (if enabled)
```

## 📁 Project Structure

```
lib/
├── main.dart                          # Application entry point
├── core/
│   ├── di/
│   │   └── locator.dart              # DI setup & service registration
│   └── network/
│       └── api_client.dart           # HTTP client wrapper
├── data/
│   ├── models/
│   │   └── user_model.dart           # Data models
│   └── repositories/
│       └── user_repository.dart      # Repository implementation
├── domain/
│   └── services/
│       └── user_service.dart         # Business logic services
└── presentation/
    └── home_screen.dart              # UI screens

test/
├── user_repository_test.dart         # Repository unit tests
└── user_service_test.dart            # Service unit tests
```

## 🔑 Key Concepts

### Dependency Injection (DI)

DI is a design pattern that deals with how components get hold of their dependencies. The Dependency Injection pattern is based on passing objects their dependencies instead of having them construct the dependencies themselves.

**Benefits:**
- Loose coupling between components
- Easier testing through mock objects
- Simplified configuration management
- Improved code reusability

### Service Locator Pattern (get_it)

`get_it` provides a simple Service Locator implementation:

```dart
// Register dependencies
locator.registerLazySingleton<UserRepository>(
  () => UserRepository(locator<ApiClient>()),
);

// Access dependencies
final userService = locator<UserService>();
```

### Repository Pattern

Repositories abstract data access logic, providing a clean interface for the application:

```dart
abstract interface class UserRepository {
  Future<List<User>> getUsers();
}

class UserRepositoryImpl implements UserRepository {
  // Implementation details hidden
}
```

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter` | SDK | Flutter framework |
| `cupertino_icons` | ^1.0.8 | iOS-style icons |
| `get_it` | ^9.2.1 | Service locator for DI |
| `dio` | ^5.9.2 | HTTP client for API calls |
| `flutter_test` | SDK | Testing framework |
| `mocktail` | ^1.0.4 | Mocking library for tests |
| `flutter_lints` | ^6.0.0 | Lint rules |

## 🧪 Running Tests

### Run All Tests

```bash
flutter test
```

### Run Tests with Coverage

```bash
flutter test --coverage
```

View coverage report:
- **Windows/Linux**: Open `coverage/lcov.info` in your code editor
- **macOS**: Use `open coverage/lcov.info` or tools like `lcov`

### Run Specific Test File

```bash
flutter test test/user_repository_test.dart
flutter test test/user_service_test.dart
```

### Watch Mode (Re-run tests on file changes)

```bash
flutter test --watch
```

## 💡 Usage Example

### Accessing Injected Dependencies

In widgets or services, access dependencies through the locator:

```dart
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final UserService _userService = locator<UserService>();

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  void _loadUsers() {
    _userService.getUsers();
  }

  @override
  Widget build(BuildContext context) {
    // UI implementation
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
    );
  }
}
```

### Writing Tests with Mocked Dependencies

```dart
void main() {
  group('UserService', () {
    late MockUserRepository mockUserRepository;
    late UserService userService;

    setUp(() {
      mockUserRepository = MockUserRepository();
      userService = UserService(mockUserRepository);
    });

    test('getUsers returns list of users', () async {
      // Arrange
      final mockUsers = [User(id: 1, name: 'John')];
      when(() => mockUserRepository.getUsers())
          .thenAnswer((_) async => mockUsers);

      // Act
      final result = await userService.getUsers();

      // Assert
      expect(result, mockUsers);
      verify(() => mockUserRepository.getUsers()).called(1);
    });
  });
}
```

## 🤝 Contributing

Contributions are welcome! To contribute:

1. **Fork** the repository
2. **Create** a feature branch: `git checkout -b feature/amazing-feature`
3. **Commit** your changes: `git commit -m 'Add amazing feature'`
4. **Push** to the branch: `git push origin feature/amazing-feature`
5. **Open** a Pull Request

### Contribution Guidelines

- Follow the existing code style and structure
- Write unit tests for new features
- Ensure all tests pass before submitting PR
- Update documentation as needed
- Keep commits focused and well-documented

## 📄 License

This project is licensed under the **MIT License** - see the LICENSE file for details.

---

## 🔗 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Guide](https://dart.dev/guides)
- [get_it Package](https://pub.dev/packages/get_it)
- [Clean Architecture in Flutter](https://resocoder.com/flutter-clean-architecture)
- [Testing Flutter Apps](https://flutter.dev/docs/testing)

## 🆘 Troubleshooting

### Dependencies Not Installing

```bash
flutter clean
flutter pub get
```

### Build Issues

```bash
flutter clean
flutter pub get
flutter pub upgrade
```

### Tests Failing

- Ensure Flutter SDK is up to date: `flutter upgrade`
- Clear test cache: `flutter test --clear-test-cache`
- Run with verbose output: `flutter test -v`

---

**Last Updated**: March 2026  
**Maintainer**: Development Team
