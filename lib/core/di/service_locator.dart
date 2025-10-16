import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/auth_remote_data_source.dart';
import '../../data/datasources/product_remote_data_source.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/cart_repository.dart';
import '../../data/repositories/product_repository.dart';
import '../../data/repositories/wishlist_repository.dart';
import '../network/http_client.dart';
import '../services/preferences_service.dart';
import '../services/auth_service.dart';

final GetIt serviceLocator = GetIt.instance;

Future<void> setupServiceLocator() async {
  serviceLocator.registerLazySingleton<Dio>(() => createDioClient());
  final SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  serviceLocator.registerSingleton<SharedPreferences>(sharedPreferences);
  serviceLocator.registerSingleton<PreferencesService>(
    PreferencesService(sharedPreferences),
  );

  serviceLocator.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(serviceLocator<Dio>()),
  );
  serviceLocator.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSource(serviceLocator<Dio>()),
  );

  serviceLocator.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      remoteDataSource: serviceLocator<AuthRemoteDataSource>(),
      sharedPreferences: serviceLocator<SharedPreferences>(),
    ),
  );
  serviceLocator.registerLazySingleton<AuthService>(() => AuthService());
  serviceLocator.registerLazySingleton<ProductRepository>(
    () => ProductRepository(
      remoteDataSource: serviceLocator<ProductRemoteDataSource>(),
    ),
  );
  serviceLocator.registerLazySingleton<CartRepository>(() => CartRepository());
  serviceLocator.registerLazySingleton<WishlistRepository>(
    () => WishlistRepository(
      sharedPreferences: serviceLocator<SharedPreferences>(),
    ),
  );
}
