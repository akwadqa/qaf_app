import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/domain/entities/app_data.dart';
import 'package:qaf/domain/entities/category.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/bloc/expenses/categories/categories_cubit.dart';
import 'package:qaf/presentation/bloc/expenses/expenses_cubit.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:qaf/presentation/views/home/expenses/expenses_list.dart';
import 'package:qaf/presentation/views/home/expenses/no_expenses_widget.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ExpensesCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppLocalizations.of(context)!.expenses),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Center(child: BlocBuilder<AppDataCubit, AppData>(
              builder: (context, state) {
                return Text(
                    '${AppLocalizations.of(context)!.event}: ${state.event}',
                    style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600));
              },
            )),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<ExpensesCubit, ExpensesState>(
                builder: (context, state) {
                  if (state is ExpensesLoadInProgress) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is ExpensesLoadFailure) {
                    return ErrorViewer(
                        errorText: state.error,
                        onRetryClicked:
                            context.read<ExpensesCubit>().getExpenses);
                  }
                  if (state is ExpensesLoadEmpty) {
                    return const NoExpensesWidget();
                  }
                  return Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        BlocBuilder<CategoriesCubit, CategoriesState>(
                            builder: (context, state) {
                          if (state is CategoriesLoadInProgress) {
                            return const Center(
                                child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(),
                            ));
                          }
                          if (state is CategoriesLoadFailure) {
                            return ErrorViewer(
                                errorText: state.error,
                                onRetryClicked: context
                                    .read<CategoriesCubit>()
                                    .getCategories);
                          }
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: DropdownButtonFormField<Category>(
                              items: (state as CategoriesLoadSuccess)
                                  .categories
                                  .map((e) => DropdownMenuItem<Category>(
                                      value: e,
                                      child: Text(e.expenseClaimTypeId)))
                                  .toList(),
                              onChanged:
                                  context.read<ExpensesCubit>().categoryFilter,
                              decoration: InputDecoration(
                                  label: Text(
                                      AppLocalizations.of(context)!.category),
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  fillColor: Colors.white,
                                  filled: true),
                            ),
                          );
                        }),
                        Expanded(
                          child: ExpensesList(
                              expenses:
                                  (state as ExpensesLoadSuccess).expenses),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
