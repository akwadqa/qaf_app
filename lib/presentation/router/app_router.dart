import 'package:auto_route/auto_route.dart';
import 'package:qaf/presentation/views/home/account/my_account_screen.dart';
import 'package:qaf/presentation/views/home/expenses/expense_card_screen.dart';
import 'package:qaf/presentation/views/home/expenses/expenses_screen.dart';
import 'package:qaf/presentation/views/home/home_screen.dart';
import 'package:qaf/presentation/views/events/select_event_screen.dart';
import 'package:qaf/presentation/views/initial_app/initial_app_screen.dart';
import 'package:qaf/presentation/views/login/login_screen.dart';

import '../views/registration/registration_screen.dart';

@MaterialAutoRouter(
  replaceInRouteName: 'Page,Route',
  routes: <AutoRoute>[
    AutoRoute(page: InitialAppScreen, initial: true),
    AutoRoute(page: LoginScreen),
    AutoRoute(page: RegistrationScreen),
    AutoRoute(page: SelectEventScreen),
    AutoRoute(page: HomeScreen,
        children: [
          AutoRoute(page: ExpensesScreen),
          AutoRoute(page: MyAccountScreen)
        ]),
    AutoRoute(page: ExpenseCardScreen)
  ],
)
class $AppRouter {}