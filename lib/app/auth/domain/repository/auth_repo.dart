import 'package:smarzzle_app/app/reset_password/presentation/create_password.dart';

abstract class AuthRepository {

  Future<dynamic> login(Map<String, dynamic> data);

  Future<dynamic> resetPassword(Map<String, dynamic> data);

  Future<dynamic> createPassword(Map<String, dynamic> data);

}