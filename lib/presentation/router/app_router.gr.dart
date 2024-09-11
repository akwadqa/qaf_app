// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [ExpenseCardScreen]
class ExpenseCardRoute extends PageRouteInfo<ExpenseCardRouteArgs> {
  ExpenseCardRoute({
    Key? key,
    String? id,
    List<PageRouteInfo>? children,
  }) : super(
          ExpenseCardRoute.name,
          args: ExpenseCardRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'ExpenseCardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ExpenseCardRouteArgs>(
          orElse: () => const ExpenseCardRouteArgs());
      return WrappedRoute(
          child: ExpenseCardScreen(
        key: args.key,
        id: args.id,
      ));
    },
  );
}

class ExpenseCardRouteArgs {
  const ExpenseCardRouteArgs({
    this.key,
    this.id,
  });

  final Key? key;

  final String? id;

  @override
  String toString() {
    return 'ExpenseCardRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [ExpensesScreen]
class ExpensesRoute extends PageRouteInfo<void> {
  const ExpensesRoute({List<PageRouteInfo>? children})
      : super(
          ExpensesRoute.name,
          initialChildren: children,
        );

  static const String name = 'ExpensesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ExpensesScreen();
    },
  );
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return WrappedRoute(child: const HomeScreen());
    },
  );
}

/// generated route for
/// [InitialAppScreen]
class InitialAppRoute extends PageRouteInfo<void> {
  const InitialAppRoute({List<PageRouteInfo>? children})
      : super(
          InitialAppRoute.name,
          initialChildren: children,
        );

  static const String name = 'InitialAppRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const InitialAppScreen();
    },
  );
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
      : super(
          LoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return WrappedRoute(child: const LoginScreen());
    },
  );
}

/// generated route for
/// [MyAccountScreen]
class MyAccountRoute extends PageRouteInfo<void> {
  const MyAccountRoute({List<PageRouteInfo>? children})
      : super(
          MyAccountRoute.name,
          initialChildren: children,
        );

  static const String name = 'MyAccountRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MyAccountScreen();
    },
  );
}

/// generated route for
/// [RegistrationScreen]
class RegistrationRoute extends PageRouteInfo<void> {
  const RegistrationRoute({List<PageRouteInfo>? children})
      : super(
          RegistrationRoute.name,
          initialChildren: children,
        );

  static const String name = 'RegistrationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return WrappedRoute(child: const RegistrationScreen());
    },
  );
}

/// generated route for
/// [SelectEventScreen]
class SelectEventRoute extends PageRouteInfo<void> {
  const SelectEventRoute({List<PageRouteInfo>? children})
      : super(
          SelectEventRoute.name,
          initialChildren: children,
        );

  static const String name = 'SelectEventRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SelectEventScreen();
    },
  );
}
