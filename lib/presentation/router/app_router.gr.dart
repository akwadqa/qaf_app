// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************
//
// ignore_for_file: type=lint

import 'package:auto_route/auto_route.dart' as _i7;
import 'package:flutter/material.dart' as _i8;

import '../views/events/select_event_screen.dart' as _i2;
import '../views/home/account/my_account_screen.dart' as _i6;
import '../views/home/expenses/expense_card_screen.dart' as _i4;
import '../views/home/expenses/expenses_screen.dart' as _i5;
import '../views/home/home_screen.dart' as _i3;
import '../views/login/login_screen.dart' as _i1;

class AppRouter extends _i7.RootStackRouter {
  AppRouter([_i8.GlobalKey<_i8.NavigatorState>? navigatorKey])
      : super(navigatorKey);

  @override
  final Map<String, _i7.PageFactory> pagesMap = {
    LoginScreen.name: (routeData) {
      return _i7.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i7.WrappedRoute(child: const _i1.LoginScreen()));
    },
    SelectEventScreen.name: (routeData) {
      return _i7.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i2.SelectEventScreen());
    },
    HomeScreen.name: (routeData) {
      return _i7.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i7.WrappedRoute(child: const _i3.HomeScreen()));
    },
    ExpenseCardScreen.name: (routeData) {
      final args = routeData.argsAs<ExpenseCardScreenArgs>(
          orElse: () => const ExpenseCardScreenArgs());
      return _i7.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i7.WrappedRoute(
              child: _i4.ExpenseCardScreen(key: args.key, id: args.id)));
    },
    ExpensesScreen.name: (routeData) {
      return _i7.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i5.ExpensesScreen());
    },
    MyAccountScreen.name: (routeData) {
      return _i7.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i6.MyAccountScreen());
    }
  };

  @override
  List<_i7.RouteConfig> get routes => [
        _i7.RouteConfig(LoginScreen.name, path: '/'),
        _i7.RouteConfig(SelectEventScreen.name, path: '/select-event-screen'),
        _i7.RouteConfig(HomeScreen.name, path: '/home-screen', children: [
          _i7.RouteConfig(ExpensesScreen.name,
              path: 'expenses-screen', parent: HomeScreen.name),
          _i7.RouteConfig(MyAccountScreen.name,
              path: 'my-account-screen', parent: HomeScreen.name)
        ]),
        _i7.RouteConfig(ExpenseCardScreen.name, path: '/expense-card-screen')
      ];
}

/// generated route for
/// [_i1.LoginScreen]
class LoginScreen extends _i7.PageRouteInfo<void> {
  const LoginScreen() : super(LoginScreen.name, path: '/');

  static const String name = 'LoginScreen';
}

/// generated route for
/// [_i2.SelectEventScreen]
class SelectEventScreen extends _i7.PageRouteInfo<void> {
  const SelectEventScreen()
      : super(SelectEventScreen.name, path: '/select-event-screen');

  static const String name = 'SelectEventScreen';
}

/// generated route for
/// [_i3.HomeScreen]
class HomeScreen extends _i7.PageRouteInfo<void> {
  const HomeScreen({List<_i7.PageRouteInfo>? children})
      : super(HomeScreen.name, path: '/home-screen', initialChildren: children);

  static const String name = 'HomeScreen';
}

/// generated route for
/// [_i4.ExpenseCardScreen]
class ExpenseCardScreen extends _i7.PageRouteInfo<ExpenseCardScreenArgs> {
  ExpenseCardScreen({_i8.Key? key, String? id})
      : super(ExpenseCardScreen.name,
            path: '/expense-card-screen',
            args: ExpenseCardScreenArgs(key: key, id: id));

  static const String name = 'ExpenseCardScreen';
}

class ExpenseCardScreenArgs {
  const ExpenseCardScreenArgs({this.key, this.id});

  final _i8.Key? key;

  final String? id;

  @override
  String toString() {
    return 'ExpenseCardScreenArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i5.ExpensesScreen]
class ExpensesScreen extends _i7.PageRouteInfo<void> {
  const ExpensesScreen() : super(ExpensesScreen.name, path: 'expenses-screen');

  static const String name = 'ExpensesScreen';
}

/// generated route for
/// [_i6.MyAccountScreen]
class MyAccountScreen extends _i7.PageRouteInfo<void> {
  const MyAccountScreen()
      : super(MyAccountScreen.name, path: 'my-account-screen');

  static const String name = 'MyAccountScreen';
}
