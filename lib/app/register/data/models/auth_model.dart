class RegisterData {
  final String status;
  final String message;
  final String data;
  final String? phoneNumber;

  RegisterData({
    required this.status,
    required this.message,
    required this.data,
    this.phoneNumber,
  });
}

class VerifyData {
  final String status;
  final String message;
  final String data;

  VerifyData({
    required this.status,
    required this.message,
    required this.data,
  });
}

class LoginData {
  final String status;
  final String message;
  final String expiresIn;
  final String next;
  final String uuid;
  final String accessToken;

  LoginData({
    required this.status,
    required this.message,
    required this.expiresIn,
    required this.next,
    required this.uuid,
    required this.accessToken,
  });
}
