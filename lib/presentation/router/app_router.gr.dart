// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************
//
// ignore_for_file: type=lint

import 'package:auto_route/auto_route.dart' as _i8;
import 'package:flutter/material.dart' as _i9;

import '../views/events/select_event_screen.dart' as _i3;
import '../views/home/account/my_account_screen.dart' as _i7;
import '../views/home/expenses/expense_card_screen.dart' as _i5;
import '../views/home/expenses/expenses_screen.dart' as _i6;
import '../views/home/home_screen.dart' as _i4;
import '../views/initial_app/initial_app_screen.dart' as _i1;
import '../views/login/login_screen.dart' as _i2;

class AppRouter extends _i8.RootStackRouter {
  AppRouter([_i9.GlobalKey<_i9.NavigatorState>? navigatorKey])
      : super(navigatorKey);

  @override
  final Map<String, _i8.PageFactory> pagesMap = {
    InitialAppScreen.name: (routeData) {
      return _i8.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i1.InitialAppScreen());
    },
    LoginScreen.name: (routeData) {
      return _i8.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i8.WrappedRoute(child: const _i2.LoginScreen()));
    },
    SelectEventScreen.name: (routeData) {
      return _i8.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i3.SelectEventScreen());
    },
    HomeScreen.name: (routeData) {
      return _i8.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i8.WrappedRoute(child: const _i4.HomeScreen()));
    },
    ExpenseCardScreen.name: (routeData) {
      final args = routeData.argsAs<ExpenseCardScreenArgs>(
          orElse: () => const ExpenseCardScreenArgs());
      return _i8.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i8.WrappedRoute(
              child: _i5.ExpenseCardScreen(key: args.key, id: args.id)));
    },
    ExpensesScreen.name: (routeData) {
      return _i8.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i6.ExpensesScreen());
    },
    MyAccountScreen.name: (routeData) {
      return _i8.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i7.MyAccountScreen());
    }
  };

  @override
  List<_i8.RouteConfig> get routes => [
        _i8.RouteConfig(InitialAppScreen.name, path: '/'),
        _i8.RouteConfig(LoginScreen.name, path: '/login-screen'),
        _i8.RouteConfig(SelectEventScreen.name, path: '/select-event-screen'),
        _i8.RouteConfig(HomeScreen.name, path: '/home-screen', children: [
          _i8.RouteConfig(ExpensesScreen.name,
              path: 'expenses-screen', parent: HomeScreen.name),
          _i8.RouteConfig(MyAccountScreen.name,
              path: 'my-account-screen', parent: HomeScreen.name)
        ]),
        _i8.RouteConfig(ExpenseCardScreen.name, path: '/expense-card-screen')
      ];
}

/// generated route for
/// [_i1.InitialAppScreen]
class InitialAppScreen extends _i8.PageRouteInfo<void> {
  const InitialAppScreen() : super(InitialAppScreen.name, path: '/');

  static const String name = 'InitialAppScreen';
}

/// generated route for
/// [_i2.LoginScreen]
class LoginScreen extends _i8.PageRouteInfo<void> {
  const LoginScreen() : super(LoginScreen.name, path: '/login-screen');

  static const String name = 'LoginScreen';
}

/// generated route for
/// [_i3.SelectEventScreen]
class SelectEventScreen extends _i8.PageRouteInfo<void> {
  const SelectEventScreen()
      : super(SelectEventScreen.name, path: '/select-event-screen');

  static const String name = 'SelectEventScreen';
}

/// generated route for
/// [_i4.HomeScreen]
class HomeScreen extends _i8.PageRouteInfo<void> {
  const HomeScreen({List<_i8.PageRouteInfo>? children})
      : super(HomeScreen.name, path: '/home-screen', initialChildren: children);

  static const String name = 'HomeScreen';
}

/// generated route for
/// [_i5.ExpenseCardScreen]
class ExpenseCardScreen extends _i8.PageRouteInfo<ExpenseCardScreenArgs> {
  ExpenseCardScreen({_i9.Key? key, String? id})
      : super(ExpenseCardScreen.name,
            path: '/expense-card-screen',
            args: ExpenseCardScreenArgs(key: key, id: id));

  static const String name = 'ExpenseCardScreen';
}

class ExpenseCardScreenArgs {
  const ExpenseCardScreenArgs({this.key, this.id});

  final _i9.Key? key;

  final String? id;

  @override
  String toString() {
    return 'ExpenseCardScreenArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i6.ExpensesScreen]
class ExpensesScreen extends _i8.PageRouteInfo<void> {
  const ExpensesScreen() : super(ExpensesScreen.name, path: 'expenses-screen');

  static const String name = 'ExpensesScreen';
}

/// generated route for
/// [_i7.MyAccountScreen]
class MyAccountScreen extends _i8.PageRouteInfo<void> {
  const MyAccountScreen()
      : super(MyAccountScreen.name, path: 'my-account-screen');

  static const String name = 'MyAccountScreen';
}
