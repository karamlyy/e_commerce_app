part of 'auth_bloc.dart';

enum AuthStatus { initial, loading, authenticated, error }

class AuthState extends Equatable {
  const AuthState({
    required this.status,
    this.token,
    this.errorMessage,
  });

  const AuthState.initial()
      : status = AuthStatus.initial,
        token = null,
        errorMessage = null;

  final AuthStatus status;
  final String? token;
  final String? errorMessage;

  AuthState copyWith({
    AuthStatus? status,
    String? token,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      token: token ?? this.token,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, token, errorMessage];
}


