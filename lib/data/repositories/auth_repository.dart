import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../datasources/auth_remote_data_source.dart';
import '../../core/error/failure.dart';
import '../../domain/entities/login_input.dart';
import '../../models/auth_result.dart';

class AuthRepository {
  AuthRepository({required this.remoteDataSource, required this.sharedPreferences});

  final AuthRemoteDataSource remoteDataSource;
  final dynamic sharedPreferences;

  Future<Either<AppFailure, AuthResult>> login(LoginInput input) async {
    try {
      final String token = await remoteDataSource.login(input: input);
      return right(AuthResult(token: token));
    } on DioException catch (e) {
      return left(AppFailure(e.message ?? 'Network error'));
    } catch (_) {
      return left(AppFailure('Unexpected error'));
    }
  }
}


