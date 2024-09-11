import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:qaf/domain/entities/category.dart';
import 'package:qaf/domain/entities/employee_expenses.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:queen_validators/queen_validators.dart';


class EmployeeExpensesListCubit extends Cubit<List<EmployeeExpenses>> {
  EmployeeExpensesListCubit() : super([const EmployeeExpenses()]);

  late final List<TextEditingController> _categoryControllers = List.generate(state.length, (index) => TextEditingController());
  late final List<TextEditingController> _amountControllers = List.generate(state.length, (index) => TextEditingController());

  List<TextEditingController> get categoryControllers => _categoryControllers;
  List<TextEditingController> get amountControllers => _amountControllers;


  Future<void> onCategoryTapped(BuildContext context, int index) async {
    Category? category = await showModalBottomSheet(
        context: context,
        builder: (context) =>
        const CategoriesCustomScrollView());
    if (category != null) {
      _categoryControllers[index].text = category.expenseClaimTypeId;
      state[index] = state[index].copyWith(employeeExpenseType: category.expenseClaimTypeId);
    }
  }

  void onSaved(String? value, int index) => state[index] = state[index].copyWith(amount: double.parse(value!));

  void addNewItem(){
    state.add(const EmployeeExpenses());
    categoryControllers.add(TextEditingController());
    amountControllers.add(TextEditingController());
    emit([...state]);
  }

  String? Function(String?)? validator(BuildContext context) => qValidator([IsRequired()]);

  @override
  Future<void> close() async {
    for (var controller in _categoryControllers) {
      controller.dispose();
    }
    for (var controller in _amountControllers) {
      controller.dispose();
    }
    super.close();
  }
}
