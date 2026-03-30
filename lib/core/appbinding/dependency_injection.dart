import 'package:get/get.dart';
import 'package:smarzzle_app/app/auth/domain/controller/auth_controller.dart';
import 'package:smarzzle_app/app/dashboard/domain/controller/dashboard_controller.dart';
import 'package:smarzzle_app/app/settings/domain/controller/settings_controller.dart';
import 'package:smarzzle_app/core/appbinding/connectivity_controller.dart';

class DependencyInjection {
  
  static void init() {
    //Get.put<NetworkController>(NetworkController(),permanent:true);
    Get.put(DashboardController());
    Get.put(AuthController());
    //Get.put(ConnectivityController());
    Get.put(SettingsController());

  }
}