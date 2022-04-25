// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************
//
// ignore_for_file: type=lint

import 'package:auto_route/auto_route.dart' as _i6;
import 'package:flutter/material.dart' as _i7;

import '../views/events/select_event_screen.dart' as _i2;
import '../views/home/account/my_account_screen.dart' as _i5;
import '../views/home/expenses/expenses_screen.dart' as _i4;
import '../views/home/home_screen.dart' as _i3;
import '../views/login/login_screen.dart' as _i1;

class AppRouter extends _i6.RootStackRouter {
  AppRouter([_i7.GlobalKey<_i7.NavigatorState>? navigatorKey])
      : super(navigatorKey);

  @override
  final Map<String, _i6.PageFactory> pagesMap = {
    LoginScreen.name: (routeData) {
      return _i6.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i1.LoginScreen());
    },
    SelectEventScreen.name: (routeData) {
      return _i6.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i2.SelectEventScreen());
    },
    HomeScreen.name: (routeData) {
      return _i6.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i3.HomeScreen());
    },
    ExpensesScreen.name: (routeData) {
      return _i6.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i4.ExpensesScreen());
    },
    MyAccountScreen.name: (routeData) {
      return _i6.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i5.MyAccountScreen());
    }
  };

  @override
  List<_i6.RouteConfig> get routes => [
        _i6.RouteConfig(LoginScreen.name, path: '/'),
        _i6.RouteConfig(SelectEventScreen.name, path: '/select-events-screen'),
        _i6.RouteConfig(HomeScreen.name, path: '/home-screen', children: [
          _i6.RouteConfig(ExpensesScreen.name,
              path: 'expenses-screen', parent: HomeScreen.name),
          _i6.RouteConfig(MyAccountScreen.name,
              path: 'my-account-screen', parent: HomeScreen.name)
        ])
      ];
}

/// generated route for
/// [_i1.LoginScreen]
class LoginScreen extends _i6.PageRouteInfo<void> {
  const LoginScreen() : super(LoginScreen.name, path: '/');

  static const String name = 'LoginScreen';
}

/// generated route for
/// [_i2.SelectEventScreen]
class SelectEventScreen extends _i6.PageRouteInfo<void> {
  const SelectEventScreen()
      : super(SelectEventScreen.name, path: '/select-events-screen');

  static const String name = 'SelectEventScreen';
}

/// generated route for
/// [_i3.HomeScreen]
class HomeScreen extends _i6.PageRouteInfo<void> {
  const HomeScreen({List<_i6.PageRouteInfo>? children})
      : super(HomeScreen.name, path: '/home-screen', initialChildren: children);

  static const String name = 'HomeScreen';
}

/// generated route for
/// [_i4.ExpensesScreen]
class ExpensesScreen extends _i6.PageRouteInfo<void> {
  const ExpensesScreen() : super(ExpensesScreen.name, path: 'expenses-screen');

  static const String name = 'ExpensesScreen';
}

/// generated route for
/// [_i5.MyAccountScreen]
class MyAccountScreen extends _i6.PageRouteInfo<void> {
  const MyAccountScreen()
      : super(MyAccountScreen.name, path: 'my-account-screen');

  static const String name = 'MyAccountScreen';
}
