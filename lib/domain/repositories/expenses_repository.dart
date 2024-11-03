import 'package:qaf/domain/entities/category.dart';
import 'package:qaf/domain/entities/expense.dart';
import 'package:qaf/domain/entities/general_response.dart';

abstract class ExpensesRepository{
  Future<GeneralResponse<List<Expense>>> getExpenses(String event, [String? category]);
  Future<GeneralResponse<List<Category>>> getCategories();
  Future<GeneralResponse<Expense?>> postExpense(Expense expense, String country);
  Future<GeneralResponse<bool?>> deleteExpense(String id);
  Future<GeneralResponse<Expense?>> updateExpense({
    required String employeeExpenseId,
    required String currency,
    required String currencyExchange,
    required String description,
    required String employeeExpenseType,
    required String amount,
  });
  Future<GeneralResponse<Expense>> getExpenseDetails(String id);
  Future<String> uploadImage(String fileName, String fileData, String docName);
}