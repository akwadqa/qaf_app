import 'package:dio/dio.dart';
import 'package:qaf/data/datasourses/remote/auth_remote_data_source.dart';
import 'package:qaf/data/models/auth_model.dart';
import 'package:qaf/domain/entities/auth.dart';
import 'package:qaf/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository{

  final AuthRemoteDataSource _authRemoteDataSource;

  AuthRepositoryImpl(this._authRemoteDataSource);

  @override
  Future<Auth> login(String username, String password) async {
    Response response = await _authRemoteDataSource.login(username, password);
    Auth auth = AuthModel.fromJson(response.data);
    return auth;
  }

}