import 'package:get_it/get_it.dart';
import 'package:qaf/data/datasourses/remote/currencies_remote_data_source.dart';
import 'package:qaf/data/datasourses/remote/dio_helper.dart';
import 'package:qaf/data/datasourses/remote/employees_remote_data_source.dart';
import 'package:qaf/data/datasourses/remote/events_remote_data_source.dart';
import 'package:qaf/data/datasourses/remote/expenses_remote_data_source.dart';
import 'package:qaf/data/datasourses/remote/utilities_remote_data_source.dart';
import 'package:qaf/data/repositories/currencies_repository_impl.dart';
import 'package:qaf/data/repositories/employees_repository_impl.dart';
import 'package:qaf/data/repositories/events_repository_impl.dart';
import 'package:qaf/data/repositories/expenses_repository_impl.dart';
import 'package:qaf/data/repositories/utilities_repository_impl.dart';
import 'package:qaf/domain/repositories/currencies_repository.dart';
import 'package:qaf/domain/repositories/employees_repository.dart';
import 'package:qaf/domain/repositories/events_repository.dart';
import 'package:qaf/domain/repositories/expenses_repository.dart';
import 'package:qaf/domain/repositories/utilities_repository.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/bloc/cuurencies/currencies_cubit.dart';
import 'package:qaf/presentation/bloc/events/events_cubit.dart';
import 'package:qaf/presentation/bloc/expenses/expense_card_cubit.dart';
import 'package:qaf/presentation/bloc/expenses/add_expense/employee_expenses_list_cubit.dart';
import 'package:qaf/presentation/bloc/expenses/categories/categories_cubit.dart';
import 'package:qaf/presentation/bloc/expenses/expenses_cubit.dart';
import 'package:qaf/presentation/bloc/registration/registration_cubit.dart';
import 'package:qaf/presentation/bloc/utilities/initial_app/initial_app_cubit.dart';
import 'package:qaf/presentation/bloc/utilities/utilities_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'presentation/bloc/login/login_cubit.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => AppInterceptors());
  getIt.registerLazySingleton(() => DioHelper());
  getIt.registerLazySingleton(() => sharedPreferences);
  getIt.registerLazySingleton<EmployeesRemoteDataSource>(
      () => EmployeesRemoteDataSourceImpl(getIt()));
  getIt.registerLazySingleton<EmployeesRepository>(
      () => EmployeesRepositoryImpl(getIt()));
  getIt.registerLazySingleton(() => AppDataCubit(getIt()));
  getIt.registerFactory(() => LoginCubit(getIt(), getIt()));
  getIt.registerLazySingleton<EventsRemoteDataSource>(
      () => EventsRemoteDataSourceImpl(getIt()));
  getIt.registerLazySingleton<EventsRepository>(
      () => EventsRepositoryImpl(getIt()));
  getIt.registerLazySingleton(() => EventsCubit(getIt()));
  getIt.registerLazySingleton<ExpensesRemoteDataSource>(
      () => ExpensesRemoteDataSourceImpl(getIt()));
  getIt.registerLazySingleton<ExpensesRepository>(
      () => ExpensesRepositoryImpl(getIt()));
  getIt.registerLazySingleton(() => ExpensesCubit(getIt(), getIt()));
  getIt.registerLazySingleton(() => CategoriesCubit(getIt()));
  getIt.registerLazySingleton<UtilitiesRemoteDataSource>(
      () => UtilitiesRemoteDataSourceImpl(getIt()));
  getIt.registerLazySingleton<UtilitiesRepository>(
      () => UtilitiesRepositoryImpl(getIt()));
  getIt.registerLazySingleton(() => UtilitiesCubit(getIt(), getIt()));
  getIt.registerLazySingleton<CurrenciesRemoteDataSource>(
      () => CurrenciesRemoteDataSourceImpl(getIt()));
  getIt.registerLazySingleton<CurrenciesRepository>(
      () => CurrenciesRepositoryImpl(getIt()));
  getIt.registerFactory(() => CurrenciesCubit(getIt(), getIt()));
  getIt.registerLazySingleton(() => EmployeeExpensesListCubit());
  getIt.registerFactoryParam<ExpenseCardCubit, String?, void>((id, _) =>
      ExpenseCardCubit(getIt(), getIt(), getIt(), id, getIt(), getIt()));
  getIt.registerFactory(() => InitialAppCubit(getIt(), getIt()));
  getIt.registerFactory(() => RegistrationCubit());
}
