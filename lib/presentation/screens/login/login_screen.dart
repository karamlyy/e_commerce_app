import 'package:e_commerce_app/presentation/theme/uicolor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/services/auth_service.dart';
import '../../../domain/entities/login_input.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/login_form_cubit.dart';
import '../../routes/app_router.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/primary_text.dart';
import '../../widgets/primary_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<AuthBloc>(create: (_) => AuthBloc(serviceLocator<AuthService>())),
        BlocProvider<LoginFormCubit>(create: (_) => LoginFormCubit()),
      ],
      child: Scaffold(
        backgroundColor: UIColor.background,
        appBar: AppBar(
          leading: Container(
            decoration: BoxDecoration(
              color: UIColor.background,

            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_back_ios),
            ),
          ),
          backgroundColor: UIColor.background,
        ),
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (BuildContext context, AuthState state) {
            if (state.status == AuthStatus.authenticated) {
              context.go(AppRouter.home);
            } else if (state.status == AuthStatus.error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: PrimaryText(state.errorMessage ?? 'Login failed')),
              );
            }
          },
          builder: (BuildContext context, AuthState state) {
            final bool loading = state.status == AuthStatus.loading;
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children:[
                    PrimaryText(
                      'Welcome back! Glad to see you, Again!',
                      size: 30,
                      weight: FontWeight.w700,
                    ),
                    32.verticalSpace,
                    BlocBuilder<LoginFormCubit, LoginFormState>(
                      buildWhen: (LoginFormState p, LoginFormState n) =>
                          p.username != n.username,
                      builder: (BuildContext context, LoginFormState fState) {
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6.0.w),
                          child: PrimaryTextField(
                            initialValue: fState.username,
                            label: 'Enter your username',
                            onChanged: context.read<LoginFormCubit>().setUsername,
                            validator: (String? v) =>
                                (v == null || v.isEmpty) ? 'Required' : null,
                          ),
                        );
                      },
                    ),
                    15.verticalSpace,
                    BlocBuilder<LoginFormCubit, LoginFormState>(
                      buildWhen: (LoginFormState p, LoginFormState n) =>
                          p.password != n.password || p.obscure != n.obscure,
                      builder: (BuildContext context, LoginFormState fState) {
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6.0.w),
                          child: PrimaryTextField(
                            initialValue: fState.password,
                            obscureText: fState.obscure,
                            label: 'Enter your password',
                            suffix: IconButton(
                              icon: Icon(
                                fState.obscure
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: context
                                  .read<LoginFormCubit>()
                                  .toggleObscure,
                            ),
                            onChanged: context.read<LoginFormCubit>().setPassword,
                            validator: (String? v) =>
                                (v == null || v.isEmpty) ? 'Required' : null,
                          ),
                        );
                      },
                    ),
                    30.verticalSpace,
                    BlocBuilder<LoginFormCubit, LoginFormState>(
                      builder: (BuildContext context, LoginFormState f) {
                        final bool disabled = f.username.trim().isEmpty || f.password.isEmpty || loading;
                        return PrimaryButton(

                          onPressed: disabled
                              ? null
                              : () {
                              if (!formKey.currentState!.validate()) return;
                              final LoginFormState f = context
                                  .read<LoginFormCubit>()
                                  .state;
                              context.read<AuthBloc>().add(
                                LoginRequested(
                                  LoginInput(
                                    username: f.username.trim(),
                                    password: f.password,
                                  ),
                                ),
                              );
                              },
                          label: 'Login',
                          loading: loading,
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
