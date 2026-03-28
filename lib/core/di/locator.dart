import 'package:flutter_di_demonstration/data/api_service.dart';
import 'package:flutter_di_demonstration/domain/user_repository.dart';
import 'package:flutter_di_demonstration/services/user_service.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<ApiService>(() => ApiService());
  locator.registerLazySingleton<UserRepository>(
    () => UserRepository(locator<ApiService>()),
  );
  locator.registerFactory<UserService>(() => UserService(locator<UserRepository>()));
}
