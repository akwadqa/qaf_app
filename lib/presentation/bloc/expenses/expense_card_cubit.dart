import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:qaf/domain/entities/currency.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/domain/entities/general_response.dart';
import 'package:qaf/domain/repositories/expenses_repository.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/bloc/expenses/expenses_cubit.dart';
import 'package:qaf/presentation/bloc/utilities/utilities_cubit.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:queen_validators/queen_validators.dart';
import 'package:qaf/global/extensions.dart';
import 'package:intl/intl.dart' as intl;

import '../../../domain/entities/category.dart';
import '../../../domain/entities/employee_expenses.dart';

part 'expense_card_state.dart';

class ExpenseCardCubit extends Cubit<ExpenseCardState> {
  ExpenseCardCubit(this._appDataCubit, this._expensesRepository, this._id,
      this._expensesCubit, this._utilitiesCubit)
      : super(ExpenseCardInitial()) {
    initial();
  }

  final AppDataCubit _appDataCubit;
  final ExpensesRepository _expensesRepository;
  final String? _id;
  final ExpensesCubit _expensesCubit;
  final UtilitiesCubit _utilitiesCubit;

  Future<void> initial() async {
    if (_id != null) {
      await _getExpenseDetails();
    }
    _eventName = _id == null
        ? _appDataCubit.state.event!.eventId
        : (state as ExpenseCardLoadSuccess).expense.eventId;
    _currencyController.text = _id == null
        ? _appDataCubit.state.event!.currency
        : (state as ExpenseCardLoadSuccess).expense.currency.currencyId;
    _currencyExchangeController.text = _id == null
        ? _appDataCubit.state.event!.currencyExchange.toString()
        : (state as ExpenseCardLoadSuccess).expense.currencyExchange.toString();
    _expenseDateController.text = _id == null
        ? DateTime.now().formattedDate
        : intl.DateFormat.yMMMMd().format(DateTime.parse(
            (state as ExpenseCardLoadSuccess).expense.expenseDate));
    _categoryController.text = _id == null
        ? ''
        : (state as ExpenseCardLoadSuccess)
            .expense
            .employeeExpenses[0]
            .employeeExpenseType!;
    _amountController.text = _id == null
        ? ''
        : (state as ExpenseCardLoadSuccess)
            .expense
            .employeeExpenses[0]
            .amount
            .toString();
  }

  Future<void> _getExpenseDetails() async {
    emit(ExpenseCardLoadInProgress());
    try {
      final GeneralResponse<Expense> response =
          await _expensesRepository.getExpenseDetails(_id!);
      if (response.error != true) {
        emit(ExpenseCardLoadSuccess(response.data));
      } else {
        emit(ExpenseCardLoadFailure(response.message));
      }
    } catch (error) {
      emit(ExpenseCardLoadFailure(error.toString()));
    }
  }

  final GlobalKey<FormState> _formKey = GlobalKey();
  GlobalKey get formKey => _formKey;

  late String _eventName;
  String get eventName => _eventName;
  XFile? _image;
  String? _description;
  String? _amount;

  String? Function(String?)? validator(BuildContext context) =>
      qValidator([IsRequired()]);

  String? Function(XFile?)? imageValidator(BuildContext context) =>
      (XFile? image) {
        if (image == null && _id == null) {
          return 'required';
        }

        return null;
      };

  void onSavedImage(XFile? value) => _image = value;

  void onSavedDescription(String? value) => _description = value;

  void onAmountSaved(String? value) => _amount = value;

  final TextEditingController _expenseDateController = TextEditingController();
  final TextEditingController _currencyController = TextEditingController();
  final TextEditingController _currencyExchangeController =
      TextEditingController();

  final TextEditingController _categoryController = TextEditingController();

  final TextEditingController _amountController = TextEditingController();

  TextEditingController get expenseDateController => _expenseDateController;
  TextEditingController get currencyController => _currencyController;
  TextEditingController get currencyExchangeController =>
      _currencyExchangeController;

  TextEditingController get categoryController => _categoryController;
  TextEditingController get amountController => _amountController;

  Future<void> onExpenseDateTapped(BuildContext context) async {
    DateTime? date = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(DateTime.now().year - 10),
        lastDate: DateTime(DateTime.now().year + 10));
    if (date != null) {
      _expenseDateController.text = date.formattedDate;
    }
  }

  Future<void> onCurrencyTapped(BuildContext context) async {
    Currency? currency = await showModalBottomSheet(
        context: context,
        builder: (context) => const CurrenciesCustomScrollView());
    if (currency != null) {
      _currencyController.text = currency.currencyId;
      _currencyExchangeController.text = currency.exchangeRate!.toString();
    }
  }

  Future<void> onCategoryTapped(BuildContext context) async {
    Category? category = await showModalBottomSheet(
        context: context,
        builder: (context) => const CategoriesCustomScrollView());
    if (category != null) {
      _categoryController.text = category.expenseClaimTypeId;
    }
  }

  Future<void> saveExpense() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      emit(ExpenseCardLoadInProgress());
      try {
        final expense = Expense(
            eventId: _eventName,
            expenseDate: _expenseDateController.text,
            currency: Currency(currencyId: _currencyController.text),
            currencyExchange: double.parse(_currencyExchangeController.text),
            description: _description!,
            image: base64Encode(await _image!.readAsBytes()),
            employeeExpenses: [
              EmployeeExpenses(
                  amount: double.parse(_amount!),
                  employeeExpenseType: _categoryController.text)
            ]);
        final GeneralResponse<Expense?> response = await _expensesRepository
            .postExpense(expense, _appDataCubit.state.event!.country);
        if (response.error != 1) {
          await uploadImage(response.data!
              .copyWith(image: base64Encode(await _image!.readAsBytes())));
          _utilitiesCubit.getUtilities();
        } else {
          emit(ExpenseCardLoadFailure(response.message));
        }
      } catch (error) {
        emit(ExpenseCardLoadFailure(error.toString()));
      }
    }
  }

  Future<void> updateExpense(String employeeExpenseId) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      emit(ExpenseCardLoadInProgress());
      try {
        final GeneralResponse<Expense?> response =
            await _expensesRepository.updateExpense(
                employeeExpenseId: employeeExpenseId,
                currency: _currencyController.text,
                currencyExchange: _currencyExchangeController.text,
                description: _description!,
                employeeExpenseType: _categoryController.text,
                amount: _amountController.text);
        if (response.error != 1) {
          if (_image != null) {
            await uploadImage(response.data!
                .copyWith(image: base64Encode(await _image!.readAsBytes())));
          } else {
            emit(ExpenseCardLoadSuccess(response.data!));
          }
          _utilitiesCubit.getUtilities();
        } else {
          emit(ExpenseCardLoadFailure(response.message));
        }
      } catch (error) {
        emit(ExpenseCardLoadFailure(error.toString()));
      }
    }
  }

  Future<void> uploadImage(Expense expense) async {
    emit(ExpenseCardLoadInProgress());
    try {
      final String data = await _expensesRepository.uploadImage(
          _image!.name, expense.image, expense.name!);
      Expense newExpense = expense.copyWith(image: data);
      emit(ExpenseCardLoadSuccess(newExpense));
      _expensesCubit.getExpenses();
    } catch (error) {
      emit(ExpenseCardUploadImageFailure(error.toString(), expense));
    }
  }

  @override
  Future<void> close() async {
    _expenseDateController.dispose();
    _currencyController.dispose();
    _currencyExchangeController.dispose();
    _categoryController.dispose();
    _amountController.dispose();
    return super.close();
  }
}
