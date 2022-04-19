import 'package:auto_route/auto_route.dart';
import 'package:qaf/presentation/views/home/home_screen.dart';
import 'package:qaf/presentation/views/events/select_event_screen.dart';
import 'package:qaf/presentation/views/login/login_screen.dart';

@MaterialAutoRouter(
  replaceInRouteName: 'Page,Route',
  routes: <AutoRoute>[
    AutoRoute(page: LoginScreen, initial: true),
    AutoRoute(page: SelectEventScreen),
    AutoRoute(page: HomeScreen),
  ],
)
class $AppRouter {}