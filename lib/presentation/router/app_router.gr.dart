// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************
//
// ignore_for_file: type=lint

import 'package:auto_route/auto_route.dart' as _i9;
import 'package:flutter/material.dart' as _i10;

import '../views/events/select_event_screen.dart' as _i4;
import '../views/home/account/my_account_screen.dart' as _i8;
import '../views/home/expenses/expense_card_screen.dart' as _i6;
import '../views/home/expenses/expenses_screen.dart' as _i7;
import '../views/home/home_screen.dart' as _i5;
import '../views/initial_app/initial_app_screen.dart' as _i1;
import '../views/login/login_screen.dart' as _i2;
import '../views/registration/registration_screen.dart' as _i3;

class AppRouter extends _i9.RootStackRouter {
  AppRouter([_i10.GlobalKey<_i10.NavigatorState>? navigatorKey])
      : super(navigatorKey);

  @override
  final Map<String, _i9.PageFactory> pagesMap = {
    InitialAppScreen.name: (routeData) {
      return _i9.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i1.InitialAppScreen());
    },
    LoginScreen.name: (routeData) {
      return _i9.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i9.WrappedRoute(child: const _i2.LoginScreen()));
    },
    RegistrationScreen.name: (routeData) {
      return _i9.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i9.WrappedRoute(child: const _i3.RegistrationScreen()));
    },
    SelectEventScreen.name: (routeData) {
      return _i9.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i4.SelectEventScreen());
    },
    HomeScreen.name: (routeData) {
      return _i9.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i9.WrappedRoute(child: const _i5.HomeScreen()));
    },
    ExpenseCardScreen.name: (routeData) {
      final args = routeData.argsAs<ExpenseCardScreenArgs>(
          orElse: () => const ExpenseCardScreenArgs());
      return _i9.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i9.WrappedRoute(
              child: _i6.ExpenseCardScreen(key: args.key, id: args.id)));
    },
    ExpensesScreen.name: (routeData) {
      return _i9.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i7.ExpensesScreen());
    },
    MyAccountScreen.name: (routeData) {
      return _i9.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i8.MyAccountScreen());
    }
  };

  @override
  List<_i9.RouteConfig> get routes => [
        _i9.RouteConfig(InitialAppScreen.name, path: '/'),
        _i9.RouteConfig(LoginScreen.name, path: '/login-screen'),
        _i9.RouteConfig(RegistrationScreen.name, path: '/registration-screen'),
        _i9.RouteConfig(SelectEventScreen.name, path: '/select-event-screen'),
        _i9.RouteConfig(HomeScreen.name, path: '/home-screen', children: [
          _i9.RouteConfig(ExpensesScreen.name,
              path: 'expenses-screen', parent: HomeScreen.name),
          _i9.RouteConfig(MyAccountScreen.name,
              path: 'my-account-screen', parent: HomeScreen.name)
        ]),
        _i9.RouteConfig(ExpenseCardScreen.name, path: '/expense-card-screen')
      ];
}

/// generated route for
/// [_i1.InitialAppScreen]
class InitialAppScreen extends _i9.PageRouteInfo<void> {
  const InitialAppScreen() : super(InitialAppScreen.name, path: '/');

  static const String name = 'InitialAppScreen';
}

/// generated route for
/// [_i2.LoginScreen]
class LoginScreen extends _i9.PageRouteInfo<void> {
  const LoginScreen() : super(LoginScreen.name, path: '/login-screen');

  static const String name = 'LoginScreen';
}

/// generated route for
/// [_i3.RegistrationScreen]
class RegistrationScreen extends _i9.PageRouteInfo<void> {
  const RegistrationScreen()
      : super(RegistrationScreen.name, path: '/registration-screen');

  static const String name = 'RegistrationScreen';
}

/// generated route for
/// [_i4.SelectEventScreen]
class SelectEventScreen extends _i9.PageRouteInfo<void> {
  const SelectEventScreen()
      : super(SelectEventScreen.name, path: '/select-event-screen');

  static const String name = 'SelectEventScreen';
}

/// generated route for
/// [_i5.HomeScreen]
class HomeScreen extends _i9.PageRouteInfo<void> {
  const HomeScreen({List<_i9.PageRouteInfo>? children})
      : super(HomeScreen.name, path: '/home-screen', initialChildren: children);

  static const String name = 'HomeScreen';
}

/// generated route for
/// [_i6.ExpenseCardScreen]
class ExpenseCardScreen extends _i9.PageRouteInfo<ExpenseCardScreenArgs> {
  ExpenseCardScreen({_i10.Key? key, String? id})
      : super(ExpenseCardScreen.name,
            path: '/expense-card-screen',
            args: ExpenseCardScreenArgs(key: key, id: id));

  static const String name = 'ExpenseCardScreen';
}

class ExpenseCardScreenArgs {
  const ExpenseCardScreenArgs({this.key, this.id});

  final _i10.Key? key;

  final String? id;

  @override
  String toString() {
    return 'ExpenseCardScreenArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i7.ExpensesScreen]
class ExpensesScreen extends _i9.PageRouteInfo<void> {
  const ExpensesScreen() : super(ExpensesScreen.name, path: 'expenses-screen');

  static const String name = 'ExpensesScreen';
}

/// generated route for
/// [_i8.MyAccountScreen]
class MyAccountScreen extends _i9.PageRouteInfo<void> {
  const MyAccountScreen()
      : super(MyAccountScreen.name, path: 'my-account-screen');

  static const String name = 'MyAccountScreen';
}
