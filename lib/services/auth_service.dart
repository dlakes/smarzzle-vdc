import 'package:get/get.dart';

class AuthService extends GetxService {
  
  Future<AuthService> init() async => this;

  final RxBool isPremium = false.obs;

  void setAuthentication(bool newValue) {
    
    isPremium.value = newValue;
  }

  bool getAuthentication() {
    
    return isPremium.value;
  }
}