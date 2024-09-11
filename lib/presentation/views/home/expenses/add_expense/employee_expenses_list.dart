import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/domain/entities/employee_expenses.dart';
import 'package:qaf/presentation/bloc/expenses/add_expense/employee_expenses_list_cubit.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:qaf/presentation/views/components/custom_text_form_field.dart';

class EmployeeExpensesList extends StatelessWidget {
  const EmployeeExpensesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<EmployeeExpensesListCubit, List<EmployeeExpenses>>(
          builder: (context, state) {
            return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      children: [
                        CustomTextFormField(
                          label: 'Category',
                          controller: context
                              .read<EmployeeExpensesListCubit>()
                              .categoryControllers[index],
                          readOnly: true,
                          validator: context
                              .read<EmployeeExpensesListCubit>()
                              .validator(context),
                          onTap: () => context
                              .read<EmployeeExpensesListCubit>()
                              .onCategoryTapped(context, index),
                          suffixIcon:
                              const Icon(Icons.keyboard_arrow_down_sharp),
                        ),
                        CustomTextFormField(
                          label: 'Expense Amount',
                          controller: context
                              .read<EmployeeExpensesListCubit>()
                              .amountControllers[index],
                          validator: context
                              .read<EmployeeExpensesListCubit>()
                              .validator(context),
                          keyboardType: TextInputType.number,
                          onSaved: (value) => context
                              .read<EmployeeExpensesListCubit>()
                              .onSaved(value, index),
                        ),
                      ],
                    ),
                  );
                },
                itemCount: state.length,
                separatorBuilder: (BuildContext context, int index) =>
                    const SizedBox(height: 12));
          },
        ),
        TextButton(
          onPressed: context.read<EmployeeExpensesListCubit>().addNewItem,
          child:
              const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.add, color: AppColors.secondary),
            SizedBox(width: 10.0),
            Text('Add New Item',
                style:
                    TextStyle(fontWeight: FontWeight.w600, color: Colors.black))
          ]),
        )
      ],
    );
  }
}
