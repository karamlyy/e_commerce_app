part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class LoginRequested extends AuthEvent {
  const LoginRequested(this.input);

  final LoginInput input;

  @override
  List<Object?> get props => <Object?>[input];
}

class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}



