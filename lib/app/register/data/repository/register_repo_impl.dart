import 'package:smarzzle_app/app/register/domain/repository/register_repo.dart';
import 'package:smarzzle_app/services/api_client.dart';

class RegisterRepositoryImpl implements RegisterRepository {

  @override
  Future<dynamic> emailValidate(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest(
        '/register',
        {
          "email": data['email']
        },
    );

    return res;
  }

  @override
  Future<dynamic> otpValidate(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest(
        '/verify-otp',
        {
          "email": data['email'],
          "otp": data['otp']
        },
    );

    return res;
  }

  @override
  Future<dynamic> resendOTP(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest(
        '/resend-otp',
        {
          "email": data['email']
        },
    );

    return res;
  }

  @override
  Future<dynamic> register(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest(
        '/register-finish',
        {
          'email': data['email'],
          'otp': data['otp'],
          'firstname': data['firstname'],
          'lastname': data['lastname'],
          'password': data['password'],
          'dob': data['dob'],
          'country': data['country'],
          'address': data['address'],
          'state': data['state'],
          'postal_code': data['postal_code'],
          'username': data['username'],
        },
    );

    return res;
    
  }
  
  @override
  Future<dynamic> setPin(Map<String, dynamic> data) async {
    
    final res = await ApiClient().postRequest(
        '/auth/profile/create-pin',
        {
          "pin": data['pin']
        },
    );

    return res;
  }
}