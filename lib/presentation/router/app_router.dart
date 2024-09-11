import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../views/events/select_event_screen.dart';
import '../views/home/account/my_account_screen.dart';
import '../views/home/expenses/expense_card_screen.dart';
import '../views/home/expenses/expenses_screen.dart';
import '../views/home/home_screen.dart';
import '../views/initial_app/initial_app_screen.dart';
import '../views/login/login_screen.dart';
import '../views/registration/registration_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: InitialAppRoute.page, initial: true),
        AutoRoute(page: LoginRoute.page),
        AutoRoute(page: RegistrationRoute.page),
        AutoRoute(page: SelectEventRoute.page),
        AutoRoute(page: HomeRoute.page, children: [
          AutoRoute(page: ExpensesRoute.page),
          AutoRoute(page: MyAccountRoute.page)
        ]),
        AutoRoute(page: ExpenseCardRoute.page)
      ];
}
