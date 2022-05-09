import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:qaf/presentation/bloc/login/login_cubit.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:qaf/presentation/router/app_router.gr.dart';

class LoginScreen extends StatelessWidget implements AutoRouteWrapper {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          SvgPicture.asset(AppConstants.lightCurvedStyle, fit: BoxFit.fill),
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(left: 25.0, right: 25.0, top: MediaQuery.of(context).size.height/4, bottom: 25.0),
              child: Form(
                key: context.read<LoginCubit>().formKey,
                child: Column(
                  children: [
                    Image.asset(AppConstants.logo, width: 200, height: 100),
                    const SizedBox(height: 30.0),
                    TextFormField(
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)!.email,
                        suffixIcon: const Icon(Icons.email_outlined),
                      ),
                      validator: context.read<LoginCubit>().validator(context),
                      onSaved: context.read<LoginCubit>().onSavedEmail,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 10.0),
                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                          hintText: AppLocalizations.of(context)!.password,
                          suffixIcon: const Icon(Icons.lock_open_outlined)
                      ),
                      validator: context.read<LoginCubit>().validator(context),
                      onSaved: context.read<LoginCubit>().onSavedPassword,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(onPressed: (){}, child: Text(AppLocalizations.of(context)!.forgotPassword))),
                    const SizedBox(height: 20.0),
                    BlocConsumer<LoginCubit, LoginState>(
                      listenWhen: (previousState, currentState) => currentState is LoginLoadSuccess || currentState is LoginAndSelectEventLoadSuccess,
                      listener: (context, state) {
                        if(state is LoginAndSelectEventLoadSuccess){
                          context.replaceRoute(const HomeScreen());
                        }
                        else{
                          context.replaceRoute(const SelectEventScreen());
                        }
                      },
                      builder: (context, state) {
                        if(state is LoginLoadInProgress){
                          return const CircularProgressIndicator();
                        }
                        else if(state is LoginLoadFailure){
                          return ErrorViewer(errorText: state.error, onRetryClicked: context.read<LoginCubit>().login);
                        }
                        else{
                          return ElevatedButton(onPressed: context.read<LoginCubit>().login, child: Text(AppLocalizations.of(context)!.login));
                        }
                      }
                    )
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
