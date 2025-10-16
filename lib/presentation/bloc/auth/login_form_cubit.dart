import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_form_state.dart';

class LoginFormCubit extends Cubit<LoginFormState> {
  LoginFormCubit()
      : super(const LoginFormState(
          username: '',
          password: '',
          obscure: true,
        ));

  void setUsername(String value) {
    emit(state.copyWith(username: value));
  }

  void setPassword(String value) {
    emit(state.copyWith(password: value));
  }

  void toggleObscure() {
    emit(state.copyWith(obscure: !state.obscure));
  }
}



