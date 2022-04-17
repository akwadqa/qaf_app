import 'package:get_it/get_it.dart';
import 'package:qaf/data/datasourses/remote/dio_helper.dart';
import 'package:qaf/data/datasourses/remote/auth_remote_data_source.dart';
import 'package:qaf/data/repositories/auth_repository_impl.dart';
import 'package:qaf/domain/repositories/auth_repository.dart';
import 'presentation/bloc/login_cubit.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerLazySingleton(() => AppInterceptors());
  getIt.registerLazySingleton(() => DioHelper());
  getIt.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(getIt()));
  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(getIt()));
  getIt.registerFactory(() => LoginCubit(getIt()));
}