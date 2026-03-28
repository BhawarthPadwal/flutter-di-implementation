import 'package:dio/dio.dart';
import 'package:flutter_di_demonstration/core/network/api_client.dart';
import 'package:flutter_di_demonstration/data/repositories/user_repository.dart';
import 'package:flutter_di_demonstration/domain/services/user_service.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<Dio>(() => Dio());
  locator.registerLazySingleton<ApiClient>(() => ApiClient(locator<Dio>()));
  locator.registerLazySingleton<UserRepository>(
    () => UserRepository(locator<ApiClient>()),
  );
  locator.registerFactory<UserService>(
    () => UserService(locator<UserRepository>()),
  );
}
