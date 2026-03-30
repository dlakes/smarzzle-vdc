abstract class RegisterRepository {

  Future<dynamic> emailValidate(Map<String, dynamic> data);

  Future<dynamic> otpValidate(Map<String, dynamic> data);

  Future<dynamic> resendOTP(Map<String, dynamic> data);

  Future<dynamic> register(Map<String, dynamic> data);

  Future<dynamic> setPin(Map<String, dynamic> data);

}