import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/presentation/views/components/components.dart';
import '../../../dependency_injection.dart';
import '../../../global/app_constants.dart';
import '../../bloc/registration/registration_cubit.dart';

@RoutePage()
class RegistrationScreen extends StatelessWidget implements AutoRouteWrapper {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const LightCurvedImage(),
          Column(
            children: [
              AppBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: 25.0,
                        right: 25.0,
                        top: MediaQuery.of(context).size.height / 12,
                        bottom: 25.0),
                    child: Form(
                      key: context.read<RegistrationCubit>().formKey,
                      child: Column(
                        children: [
                          Image.asset(AppConstants.logo, height: 300),
                          TextFormField(
                            decoration: const InputDecoration(
                              hintText: 'Full name',
                              suffixIcon: Icon(Icons.person_outline_rounded),
                            ),
                            validator: context
                                .read<RegistrationCubit>()
                                .fullNameValidator(context),
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 10.0),
                          TextFormField(
                            decoration: const InputDecoration(
                              hintText: 'Email',
                              suffixIcon: Icon(Icons.email_outlined),
                            ),
                            validator: context
                                .read<RegistrationCubit>()
                                .emailValidator(context),
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 10.0),
                          PasswordTextField(
                            validator: context
                                .read<RegistrationCubit>()
                                .passwordValidator(context),
                          ),
                          const SizedBox(height: 20.0),
                          BlocConsumer<RegistrationCubit, RegistrationState>(
                              listenWhen: (previousState, currentState) =>
                                  currentState is RegisterLoadSuccess,
                              listener: (context, state) {
                                if (state is RegisterLoadSuccess) {
                                  _showSnackBar(context, state.message);
                                  context.maybePop();
                                }
                              },
                              builder: (context, state) {
                                if (state is RegisterLoadInProgress) {
                                  return const CircularProgressIndicator();
                                } else {
                                  return ElevatedButton(
                                      onPressed: context
                                          .read<RegistrationCubit>()
                                          .register,
                                      child: const Text('Register'));
                                }
                              }),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    final snackBar = SnackBar(
      content: Text(message),
      duration: const Duration(seconds: 5),
      action: SnackBarAction(
        label: 'Done',
        textColor: Colors.white,
        onPressed: () {},
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RegistrationCubit>(),
      child: this,
    );
  }
}
