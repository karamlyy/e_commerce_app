import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failure.dart';
import '../../../core/services/auth_service.dart';
import '../../../domain/entities/login_input.dart';
import '../../../models/auth_result.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._authService) : super(const AuthState.initial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }

  final AuthService _authService;

  Future<void> _onLoginRequested(LoginRequested event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _authService.login(event.input);
    await result.fold<Future<void>>(
      (AppFailure failure) async {
        emit(state.copyWith(status: AuthStatus.error, errorMessage: failure.message));
      },
      (AuthResult data) async {
        emit(state.copyWith(status: AuthStatus.authenticated, token: data.token));
      },
    );
  }

  Future<void> _onLogoutRequested(LogoutRequested event, Emitter<AuthState> emit) async {
    emit(const AuthState.initial());
  }
}



