import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/domain/entities/app_data.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/bloc/expenses/expenses_cubit.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:qaf/presentation/views/home/expenses/expenses_list.dart';
import 'package:qaf/presentation/views/home/expenses/no_expenses_widget.dart';

@RoutePage()
class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ExpensesCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Expenses'),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Center(child: BlocBuilder<AppDataCubit, AppData>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text('Event: ${state.event!.eventId}',
                      style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600)),
                );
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
                  return RefreshIndicator.adaptive(
                    onRefresh: context.read<ExpensesCubit>().getExpenses ,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: ExpensesList(
                          expenses: (state as ExpensesLoadSuccess).expenses),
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
