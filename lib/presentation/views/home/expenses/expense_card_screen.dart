import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:auto_route/auto_route.dart';
import 'package:qaf/presentation/bloc/expenses/expense_card_cubit.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:qaf/presentation/theme/app_theme.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:qaf/presentation/views/home/expenses/employee_expenses_table.dart';
import 'package:qaf/presentation/views/home/expenses/expense_image_form_field.dart';

@RoutePage()
class ExpenseCardScreen extends StatelessWidget implements AutoRouteWrapper {
  const ExpenseCardScreen({super.key, this.id});
  final String? id;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          SvgPicture.asset(AppConstants.pinkCurvedStyle, fit: BoxFit.fill),
          Form(
            key: context.read<ExpenseCardCubit>().formKey,
            child: id != null
                ? BlocBuilder<ExpenseCardCubit, ExpenseCardState>(
                    builder: (BuildContext context, state) {
                      if (state is ExpenseCardLoadInProgress) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state is ExpenseCardLoadFailure) {
                        return ErrorViewer(
                            errorText: state.error,
                            onRetryClicked:
                                context.read<ExpenseCardCubit>().initial);
                      }
                      return _Body(
                          expense: (state as ExpenseCardLoadSuccess).expense);
                    },
                  )
                : const _Body(),
          )
        ],
      ),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ExpenseCardCubit>(param1: id, param2: _),
      child: this,
    );
  }
}

class _Body extends StatefulWidget {
  const _Body({this.expense});
  final Expense? expense;

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  bool _isEditable = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: MediaQuery.of(context).size.height / 7),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const CustomBackButton(),
            Text(
                _isEditable
                    ? 'Edit Expense'
                    : widget.expense == null
                        ? 'New Expense'
                        : 'Expense Details',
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
                      if (widget.expense != null)
                        Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: RichText(
                                text: TextSpan(
                                    text: 'Expense ID: ',
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                    children: [
                                  TextSpan(
                                      text: widget.expense!.name!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                              fontWeight: FontWeight.bold))
                                ]))),
                      if (widget.expense != null) const SizedBox(height: 20.0),
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Column(
                              children: [
                                CustomTextFormField(
                                  initialValue: context
                                      .read<ExpenseCardCubit>()
                                      .eventName,
                                  label: 'Event Name',
                                  isFilled: true,
                                  readOnly: true,
                                  maxLines: context
                                              .read<ExpenseCardCubit>()
                                              .eventName
                                              .length >
                                          40
                                      ? 2
                                      : null,
                                ),
                                const SizedBox(height: 12),
                                CustomTextFormField(
                                  label: 'Expense Date',
                                  isFilled: true,
                                  validator: context
                                      .read<ExpenseCardCubit>()
                                      .validator(context),
                                  readOnly: true,
                                  controller: context
                                      .read<ExpenseCardCubit>()
                                      .expenseDateController,
                                  suffixIcon:
                                      _isEditable || widget.expense == null
                                          ? const Icon(Icons.edit)
                                          : null,
                                  onTap: _isEditable || widget.expense == null
                                      ? () => context
                                          .read<ExpenseCardCubit>()
                                          .onExpenseDateTapped(context)
                                      : null,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10.0),
                          Expanded(
                              child: ExpenseImageFormField(
                            context: context,
                            validator: context
                                .read<ExpenseCardCubit>()
                                .imageValidator(context),
                            onSaved:
                                context.read<ExpenseCardCubit>().onSavedImage,
                            readOnly: !_isEditable && widget.expense != null,
                            url: widget.expense?.image,
                          ))
                        ],
                      ),
                      const SizedBox(height: 12),
                      CustomTextFormField(
                        controller:
                            context.read<ExpenseCardCubit>().currencyController,
                        validator:
                            context.read<ExpenseCardCubit>().validator(context),
                        label: 'Currency',
                        readOnly: true,
                        onTap: _isEditable || widget.expense == null
                            ? () => context
                                .read<ExpenseCardCubit>()
                                .onCurrencyTapped(context)
                            : null,
                        suffixIcon: widget.expense == null
                            ? const Icon(Icons.keyboard_arrow_down_sharp)
                            : null,
                      ),
                      const SizedBox(height: 12),
                      CustomTextFormField(
                        controller: context
                            .read<ExpenseCardCubit>()
                            .currencyExchangeController,
                        label: 'Currency Exchange',
                        readOnly: _isEditable ? false : widget.expense != null,
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        validator:
                            context.read<ExpenseCardCubit>().validator(context),
                      ),
                    ],
                  ),
                ),
                widget.expense == null || _isEditable
                    ? Container(
                        color: Colors.white,
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          children: [
                            CustomTextFormField(
                              label: 'Category',
                              controller: context
                                  .read<ExpenseCardCubit>()
                                  .categoryController,
                              readOnly: true,
                              validator: context
                                  .read<ExpenseCardCubit>()
                                  .validator(context),
                              onTap: () => context
                                  .read<ExpenseCardCubit>()
                                  .onCategoryTapped(context),
                              suffixIcon:
                                  const Icon(Icons.keyboard_arrow_down_sharp),
                            ),
                            CustomTextFormField(
                              label: 'Expense Amount',
                              controller: context
                                  .read<ExpenseCardCubit>()
                                  .amountController,
                              validator: context
                                  .read<ExpenseCardCubit>()
                                  .validator(context),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true),
                              onSaved: (value) => context
                                  .read<ExpenseCardCubit>()
                                  .onAmountSaved(value),
                            ),
                          ],
                        ),
                      )
                    : EmployeeExpensesTable(expense: widget.expense!),
                const SizedBox(height: 20.0),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (widget.expense == null)
                              const Text('Add Comments',
                                  style: TextStyle(
                                      fontSize: 12.0,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey)),
                            if (widget.expense == null)
                              const SizedBox(height: 10.0),
                            const Text('Description'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5.0),
                      TextFormField(
                        readOnly: _isEditable ? false : widget.expense != null,
                        decoration: const InputDecoration(
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: Colors.grey,
                                    width: AppTheme.inputBorderWidth),
                                borderRadius: AppTheme.inputBorderRadius)),
                        initialValue: widget.expense?.description,
                        validator:
                            context.read<ExpenseCardCubit>().validator(context),
                        onSaved:
                            context.read<ExpenseCardCubit>().onSavedDescription,
                      ),
                      const SizedBox(height: 20.0),
                      if (widget.expense == null || _isEditable)
                        BlocConsumer<ExpenseCardCubit, ExpenseCardState>(
                            listener:
                                (BuildContext context, ExpenseCardState state) {
                          if (state is ExpenseCardLoadSuccess) {
                            context.router.popUntilRoot();
                          }
                        }, builder:
                                (BuildContext context, ExpenseCardState state) {
                          if (state is ExpenseCardLoadInProgress) {
                            return const CircularProgressIndicator();
                          } else if (state is ExpenseCardLoadFailure) {
                            return ErrorViewer(
                                errorText: state.error,
                                onRetryClicked: () => _isEditable
                                    ? context
                                        .read<ExpenseCardCubit>()
                                        .updateExpense(widget.expense!.name!)
                                    : context
                                        .read<ExpenseCardCubit>()
                                        .saveExpense());
                          } else if (state is ExpenseCardUploadImageFailure) {
                            return ErrorViewer(
                                errorText: state.error,
                                onRetryClicked: () => context
                                    .read<ExpenseCardCubit>()
                                    .uploadImage(state.expense));
                          }
                          return ElevatedButton(
                              onPressed: () => _isEditable
                                  ? context
                                      .read<ExpenseCardCubit>()
                                      .updateExpense(widget.expense!.name!)
                                  : context
                                      .read<ExpenseCardCubit>()
                                      .saveExpense(),
                              child: Text(_isEditable
                                  ? 'Update Expense'
                                  : 'Save Expense'));
                        })
                      else
                        ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _isEditable = true;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey),
                            child: const Text('Update Expense')),
                      const SizedBox(height: 20.0),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
