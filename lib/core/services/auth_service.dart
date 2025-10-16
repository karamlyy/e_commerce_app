import 'package:dartz/dartz.dart';
import 'package:e_commerce_app/core/di/service_locator.dart';
import 'package:e_commerce_app/core/error/failure.dart';
import 'package:e_commerce_app/core/services/preferences_service.dart';
import 'package:e_commerce_app/data/repositories/auth_repository.dart';
import 'package:e_commerce_app/domain/entities/login_input.dart';
import 'package:e_commerce_app/models/auth_result.dart';

class AuthService {

  final preferencesService = serviceLocator<PreferencesService>();

  Future<Either<AppFailure, AuthResult>> login(LoginInput input) async {
    final Either<AppFailure, AuthResult> result =
        await serviceLocator<AuthRepository>().login(input);
    return result.fold(
      (AppFailure failure) => left(failure),
      (AuthResult data) async {
        await preferencesService.setToken(data.token);
        await preferencesService.setAuthorizationPassed(true);

        return right(data);
      },
    );
  }

  static Future<void> logout() async {
    await serviceLocator<PreferencesService>().setAuthorizationPassed(false);
    await serviceLocator<PreferencesService>().setToken('');
  }

}