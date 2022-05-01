import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:qaf/presentation/router/app_router.gr.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
        routes: const [
          ExpensesScreen(),
          MyAccountScreen(),
        ],
        bottomNavigationBuilder: (_, tabsRouter) {
          return CustomBottomNavigationBar(
            currentIndex: tabsRouter.activeIndex,
            onPressed: tabsRouter.setActiveIndex,
            onFloatingActionButtonPressed: () => context.pushRoute(const AddExpenseScreen()),
            labels: [
              AppLocalizations.of(context)!.expense,
              AppLocalizations.of(context)!.account,
            ],
          );
        },
      );
  }
}
