import 'package:qaf/domain/entities/category.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/domain/entities/general_response.dart';

abstract class ExpensesRepository{
  Future<GeneralResponse<List<Expense>>> getExpenses(String event, [String? category]);
  Future<GeneralResponse<List<Category>>> getCategories();
}