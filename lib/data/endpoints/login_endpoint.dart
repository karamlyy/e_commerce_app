import '../../core/network/endpoint.dart';
import '../../core/network/api_routes.dart';
import '../../domain/entities/login_input.dart';

class LoginEndpoint extends Endpoint {
  LoginEndpoint(this.loginInput);

  final LoginInput loginInput;

  @override
  String get route => ApiRoutes.login;

  @override
  HttpMethod get httpMethod => HttpMethod.post;

  @override
  Map<String, dynamic>? get body => <String, dynamic>{
        'username': loginInput.username,
        'password': loginInput.password,
      };
}



