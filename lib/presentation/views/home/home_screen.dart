import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/presentation/router/app_router.gr.dart';
import 'package:qaf/presentation/views/components/components.dart';

import '../../../dependency_injection.dart';
import '../../bloc/utilities/utilities_cubit.dart';

class HomeScreen extends StatelessWidget implements AutoRouteWrapper {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: AutoTabsScaffold(
          routes: const [
            ExpensesScreen(),
            MyAccountScreen(),
          ],
          bottomNavigationBuilder: (_, tabsRouter) {
            return CustomBottomNavigationBar(
              currentIndex: tabsRouter.activeIndex,
              onPressed: tabsRouter.setActiveIndex,
              onFloatingActionButtonPressed: () => context.pushRoute(ExpenseCardScreen()),
              labels: const [
                'Expense',
                'Account',
              ],
            );
          },
        ),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
        create: (_) => getIt<UtilitiesCubit>(),
        child: this,
    );
  }
}
