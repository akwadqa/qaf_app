import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:qaf/data/datasourses/remote/dio_helper.dart';
import 'package:qaf/data/datasourses/remote/employees_remote_data_source.dart';
import 'package:qaf/data/datasourses/remote/events_remote_data_source.dart';
import 'package:qaf/data/datasourses/remote/expenses_remote_data_source.dart';
import 'package:qaf/data/repositories/employees_repository_impl.dart';
import 'package:qaf/data/repositories/events_repository_impl.dart';
import 'package:qaf/data/repositories/expenses_repository_impl.dart';
import 'package:qaf/domain/repositories/employees_repository.dart';
import 'package:qaf/domain/repositories/events_repository.dart';
import 'package:qaf/domain/repositories/expenses_repository.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/bloc/event/events_cubit.dart';
import 'package:qaf/presentation/bloc/event/select_event/select_event_cubit.dart';
import 'package:qaf/presentation/bloc/expense/categories/categories_cubit.dart';
import 'package:qaf/presentation/bloc/expense/expenses_cubit.dart';
import 'presentation/bloc/login/login_cubit.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerLazySingleton(() => AppInterceptors());
  getIt.registerLazySingleton(() => DioHelper());
  getIt.registerLazySingleton(() => const FlutterSecureStorage());
  getIt.registerLazySingleton<EmployeesRemoteDataSource>(() => EmployeesRemoteDataSourceImpl(getIt()));
  getIt.registerLazySingleton<EmployeesRepository>(() => EmployeesRepositoryImpl(getIt()));
  getIt.registerLazySingleton(() => AppDataCubit(getIt()));
  getIt.registerFactory(() => LoginCubit(getIt(), getIt()));
  getIt.registerLazySingleton<EventsRemoteDataSource>(() => EventsRemoteDataSourceImpl(getIt()));
  getIt.registerLazySingleton<EventsRepository>(() => EventsRepositoryImpl(getIt()));
  getIt.registerFactory(() => EventsCubit(getIt()));
  getIt.registerFactory(() => SelectEventCubit(getIt()));
  getIt.registerLazySingleton<ExpensesRemoteDataSource>(() => ExpensesRemoteDataSourceImpl(getIt()));
  getIt.registerLazySingleton<ExpensesRepository>(() => ExpensesRepositoryImpl(getIt()));
  getIt.registerFactory(() => ExpensesCubit(getIt(), getIt()));
  getIt.registerFactory(() => CategoriesCubit(getIt()));
}