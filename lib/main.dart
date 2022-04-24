import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/bloc/app_observer.dart';
import 'package:qaf/presentation/bloc/event/events_cubit.dart';
import 'package:qaf/presentation/bloc/expense/categories/categories_cubit.dart';
import 'package:qaf/presentation/views/app.dart';

void main() {
  setup();
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  BlocOverrides.runZoned(
      () => runApp(MultiBlocProvider(providers: [
            BlocProvider(create: (_) => getIt<AppDataCubit>()),
            BlocProvider(create: (_) => getIt<EventsCubit>()),
            BlocProvider(create: (_) => getIt<CategoriesCubit>())
          ], child: App())),
      blocObserver: AppObserver());
}
