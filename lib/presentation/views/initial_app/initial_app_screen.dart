import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/presentation/bloc/utilities/initial_app/initial_app_cubit.dart';
import 'package:qaf/presentation/router/app_router.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../global/app_constants.dart';
import '../components/error_viewer.dart';

@RoutePage()
class InitialAppScreen extends StatelessWidget {
  const InitialAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<InitialAppCubit>(
      create: (_) => getIt<InitialAppCubit>(),
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppConstants.logo, height: 300),
            BlocConsumer<InitialAppCubit, InitialAppState>(
                builder: (context, state) {
              if (state is InitialAppLoadInProgress) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is InitialAppLoadFailure) {
                return ErrorViewer(
                    errorText: state.error,
                    onRetryClicked:
                        context.read<InitialAppCubit>().getVersionData);
              } else if (state is InitialAppLoadSuccess) {
                return Column(
                  children: [
                    Text('Time To Update!',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary)),
                    const SizedBox(height: 20),
                    Text(
                        'New Version: ${Platform.isAndroid ? state.versionData.androidApiVersion : state.versionData.iosApiVersion}',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 60.0, vertical: 20.0),
                      child: Text(state.versionData.appUpdateMessage,
                          style: Theme.of(context).textTheme.bodyLarge),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                        onPressed: _launchUpdateUrl,
                        child: const Text('Update')),
                    if (state.versionData.mandatoryToUpdate == 0)
                      TextButton(
                          onPressed:
                              context.read<InitialAppCubit>().moveToNextScreen,
                          child: const Text('NOT NOW'))
                  ],
                );
              }
              return const SizedBox();
            }, listener: (previousState, currentState) {
              if (currentState is Authenticated) {
                context.replaceRoute(const HomeRoute());
              } else if (currentState is PartialAuthenticated) {
                context.replaceRoute(const SelectEventRoute());
              } else if (currentState is Unauthenticated) {
                context.replaceRoute(const LoginRoute());
              }
            })
          ],
        ),
      ),
    );
  }

  void _launchUpdateUrl() {
    final url = Platform.isAndroid
        ? AppConstants.googlePlayLink
        : AppConstants.appStoreLink;
    launchUrl(Uri.parse(url));
  }
}
