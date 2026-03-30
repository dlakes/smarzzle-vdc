import 'package:get/get.dart';
import 'package:smarzzle_app/app/auth/domain/controller/auth_controller.dart';
import 'package:smarzzle_app/core/appbinding/connectivity_controller.dart';

class SmarzzleAppBinding extends Bindings {
  @override
  void dependencies() {
    //Get.put(AuthController(), permanent: true);
    Get.lazyPut<AuthController>(() => AuthController());
    //Get.put<NetworkController>(NetworkController(),permanent:true);
    Get.lazyPut<ConnectivityController>(() => ConnectivityController());
  }
}
