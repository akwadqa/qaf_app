import 'package:auto_route/auto_route.dart';
import 'package:qaf/presentation/views/auth/login_screen.dart';
import 'package:qaf/presentation/views/home/initial_data_screen.dart';

@MaterialAutoRouter(
  replaceInRouteName: 'Page,Route',
  routes: <AutoRoute>[
    AutoRoute(page: LoginScreen, initial: true),
    AutoRoute(page: InitialDataScreen),
  ],
)
class $AppRouter {}