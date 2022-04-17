import 'package:qaf/domain/entities/auth.dart';

abstract class AuthRepository{
  Future<Auth> login(String username, String password);
}