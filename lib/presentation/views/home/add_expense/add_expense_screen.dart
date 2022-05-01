import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:qaf/presentation/bloc/add_expense/add_expense_cubit.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:qaf/presentation/views/home/add_expense/employee_expenses_list.dart';
import 'package:qaf/presentation/views/home/add_expense/expense_image_form_field.dart';

class AddExpenseScreen extends StatelessWidget implements AutoRouteWrapper {
  const AddExpenseScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          SvgPicture.asset(AppConstants.pinkCurvedStyle, fit: BoxFit.fill),
          Form(
            key: context.read<AddExpenseCubit>().formKey,
            child: Column(
              children: [
                const SizedBox(height: 120),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const CustomBackButton(),
                    Text(AppLocalizations.of(context)!.newExpense,
                        style: const TextStyle(
                            fontSize: 22.0,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary)),
                    const Opacity(opacity: 0.0, child: CustomBackButton()),
                  ],
                ),
                const SizedBox(height: 15.0),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          color: Colors.white,
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                      children: [
                                        CustomTextFormField(
                                          initialValue: context.read<AddExpenseCubit>().eventName,
                                          label:
                                              AppLocalizations.of(context)!.eventName,
                                          isFilled: true,
                                          readOnly: true,
                                        ),
                                        const SizedBox(height: 12),
                                        CustomTextFormField(
                                            label: AppLocalizations.of(context)!
                                                .expenseDate,
                                            isFilled: true,
                                          validator: context.read<AddExpenseCubit>().validator(context),
                                          readOnly: true,
                                          controller: context.read<AddExpenseCubit>().expenseDateController,
                                          suffixIcon: const Icon(Icons.edit),
                                          onTap: () => context.read<AddExpenseCubit>().onExpenseDateTapped(context),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                      child: ExpenseImageFormField(context: context, validator: context.read<AddExpenseCubit>().imageValidator(context), onSaved: context.read<AddExpenseCubit>().onSavedImage,)
                                  )
                                ],
                              ),
                              const SizedBox(height: 12),
                              CustomTextFormField(
                                controller: context.read<AddExpenseCubit>().currencyController,
                                validator: context.read<AddExpenseCubit>().validator(context),
                                label: AppLocalizations.of(context)!
                                    .currency,
                                readOnly: true,
                                onTap: () => context.read<AddExpenseCubit>().onCurrencyTapped(context),
                                suffixIcon: const Icon(Icons.keyboard_arrow_down_sharp),
                              ),
                              const SizedBox(height: 12),
                              CustomTextFormField(
                                controller: context.read<AddExpenseCubit>().currencyExchangeController,
                                label:
                                AppLocalizations.of(context)!.currencyExchange,
                                readOnly: true,
                                validator: context.read<AddExpenseCubit>().validator(context),
                              ),
                            ],
                          ),
                        ),
                        const EmployeeExpensesList(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AddExpenseCubit>(),
      child: this,
    );
  }
}
