import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/bloc/app_observer.dart';
import 'package:qaf/presentation/bloc/cuurencies/currencies_cubit.dart';
import 'package:qaf/presentation/bloc/events/events_cubit.dart';
import 'package:qaf/presentation/bloc/expenses/categories/categories_cubit.dart';
import 'package:qaf/presentation/bloc/utilities/utilities_cubit.dart';
import 'package:qaf/presentation/views/app.dart';

void main() {
  setup();
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  BlocOverrides.runZoned(
      () => runApp(MultiBlocProvider(providers: [
            BlocProvider(create: (_) => getIt<AppDataCubit>()),
            BlocProvider(create: (_) => getIt<EventsCubit>()),
            BlocProvider(create: (_) => getIt<CategoriesCubit>()),
            BlocProvider(create: (_) => getIt<CurrenciesCubit>()),
          ], child: App())),
      blocObserver: AppObserver()
  );
}
