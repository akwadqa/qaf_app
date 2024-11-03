import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/presentation/router/app_router.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:auto_route/auto_route.dart';
import 'package:qaf/presentation/views/components/app_rounded_corners.dart';

import '../../../../global/util.dart';
import '../../../bloc/expenses/expenses_cubit.dart';

class ExpensesItem extends StatelessWidget {
  const ExpensesItem({super.key, required this.expenseItem});
  final Expense expenseItem;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pushRoute(ExpenseCardRoute(id: expenseItem.name)),
      child: Dismissible(
        key: Key(expenseItem.name!),
        direction: DismissDirection.endToStart,
        confirmDismiss: (_) async {
          final result = await showDialog(
              context: context,
              builder: (context) => AlertDialog.adaptive(
                    title: const Text('Are you sure?'),
                    actions: [
                      TextButton(
                          onPressed: () => context.maybePop(true),
                          child: const Text('Yes')),
                      TextButton(
                          onPressed: () => context.maybePop(false),
                          child: const Text('No'))
                    ],
                  ));

          if (!context.mounted) return false;

          if (result) {
            context.read<ExpensesCubit>().deleteExpense(expenseItem.name!);
            return true;
          }

          return false;
        },
        background: Container(
          color: Colors.red,
          alignment: AlignmentDirectional.centerEnd,
          padding: const EdgeInsets.only(right: 20.0),
          child: const Icon(Icons.delete, color: Colors.white, size: 32.0),
        ),
        child: Card(
          child: Row(
            children: [
              Expanded(
                  child: AppRoundedCorners(
                      child: Image.network(expenseItem.image,
                          height: 110.0, fit: BoxFit.cover))),
              Expanded(
                flex: 3,
                child: DefaultTextStyle.merge(
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 15.0,
                      fontWeight: FontWeight.w600),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8.0, vertical: 15.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(expenseItem.name!),
                            Text(
                                '${expenseItem.currency.symbol} ${Util().addCommonToNumber(expenseItem.total)}',
                                style: const TextStyle(fontSize: 12.0))
                          ],
                        ),
                        const SizedBox(height: 5.0),
                        Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(expenseItem.description,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(color: AppColors.darkGray))),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                DateFormat.yMMMMd().format(
                                    DateTime.parse(expenseItem.expenseDate)),
                                style: const TextStyle(fontSize: 12.0)),
                            Text(
                                '${expenseItem.baseCurrency} ${Util().addCommonToNumber(expenseItem.baseTotal)}',
                                style: const TextStyle(fontSize: 14.0))
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
