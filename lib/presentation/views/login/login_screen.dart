import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/bloc/login/login_cubit.dart';
import 'package:qaf/presentation/router/app_router.dart';
import 'package:qaf/presentation/views/components/components.dart';

@RoutePage()
class LoginScreen extends StatelessWidget implements AutoRouteWrapper {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const LightCurvedImage(),
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                  left: 25.0,
                  right: 25.0,
                  top: MediaQuery.of(context).size.height / 6,
                  bottom: 25.0),
              child: Form(
                key: context.read<LoginCubit>().formKey,
                child: Column(
                  children: [
                    Image.asset(AppConstants.logo, height: 300),
                    TextFormField(
                      decoration: const InputDecoration(
                        hintText: 'Email',
                        suffixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: context.read<LoginCubit>().validator(context),
                      onSaved: context.read<LoginCubit>().onSavedEmail,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 10.0),
                    PasswordTextField(
                      validator: context.read<LoginCubit>().validator(context),
                      onSaved: context.read<LoginCubit>().onSavedPassword,
                    ),
                    const SizedBox(height: 20.0),
                    BlocConsumer<LoginCubit, LoginState>(
                        listenWhen: (previousState, currentState) =>
                            currentState is LoginLoadSuccess,
                        listener: (context, state) {
                          if (state is LoginLoadSuccess) {
                            context.replaceRoute(const SelectEventRoute());
                          }
                        },
                        builder: (context, state) {
                          if (state is LoginLoadInProgress) {
                            return const CircularProgressIndicator();
                          } else if (state is LoginLoadFailure) {
                            return ErrorViewer(
                                errorText: state.error,
                                onRetryClicked:
                                    context.read<LoginCubit>().login);
                          } else {
                            return ElevatedButton(
                                onPressed: context.read<LoginCubit>().login,
                                child: const Text('Login'));
                          }
                        }),
                    const SizedBox(height: 30.0),
                    TextButton(
                        onPressed: () =>
                            context.pushRoute(const RegistrationRoute()),
                        child:
                            const Text('Don\'t have an account? Register now!'))
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LoginCubit>(),
      child: this,
    );
  }
}
