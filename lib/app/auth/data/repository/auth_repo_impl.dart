import 'package:smarzzle_app/app/auth/domain/repository/auth_repo.dart';
import 'package:smarzzle_app/services/api_client.dart';

class AuthRepositoryImpl implements AuthRepository {

  @override
  Future<dynamic> login(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest(
        '/login',
        {
          "email": data['email'],
          "password": data['password']
        },
    );

    return res;
  }

  @override
  Future<dynamic> resetPassword(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest(
        '/forgot-password',
        {
          "email": data['email'],
        },
    );

    return res;
  }

  @override
  Future<dynamic> createPassword(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest(
        '/reset-password',
        {
          "token": data['token'],
          "password": data['password']
        },
    );

    return res;
  }
  
}