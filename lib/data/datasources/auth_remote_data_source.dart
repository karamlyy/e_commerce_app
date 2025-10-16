import 'package:dio/dio.dart';
import '../../domain/entities/login_input.dart';
import '../endpoints/login_endpoint.dart';

class AuthRemoteDataSource {
  AuthRemoteDataSource(this._dio);

  final Dio _dio;

  Future<String> login({required LoginInput input}) async {
    final LoginEndpoint endpoint = LoginEndpoint(input);
    final Response<dynamic> response = await _dio.post(
      endpoint.route,
      data: endpoint.body,
    );

    if ((response.statusCode ?? 0) >= 200 && (response.statusCode ?? 0) < 400 && response.data is Map<String, dynamic>) {
      final Map<String, dynamic> body = response.data as Map<String, dynamic>;
      final String? token = body['token'] as String?;
      if (token == null || token.isEmpty) {
        throw DioException.badResponse(
          statusCode: response.statusCode ?? 500,
          requestOptions: response.requestOptions,
          response: response,
        );
      }
      return token;
    }
    throw DioException.badResponse(
      statusCode: response.statusCode ?? 500,
      requestOptions: response.requestOptions,
      response: response,
    );
  }
}


