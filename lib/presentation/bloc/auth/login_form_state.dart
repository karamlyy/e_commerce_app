part of 'login_form_cubit.dart';

class LoginFormState extends Equatable {
  const LoginFormState({required this.username, required this.password, required this.obscure});

  final String username;
  final String password;
  final bool obscure;

  LoginFormState copyWith({String? username, String? password, bool? obscure}) {
    return LoginFormState(
      username: username ?? this.username,
      password: password ?? this.password,
      obscure: obscure ?? this.obscure,
    );
  }

  @override
  List<Object?> get props => <Object?>[username, password, obscure];
}



