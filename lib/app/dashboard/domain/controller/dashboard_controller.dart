import 'package:get/get.dart';
import 'package:smarzzle_app/services/logger_service.dart';
import 'package:smarzzle_app/services/auth_service.dart';
import 'package:smarzzle_app/app/dashboard/data/repository/dashboard_repo_impl.dart';
import 'package:smarzzle_app/app/dashboard/data/model/user_model.dart';

class DashboardController extends GetxController {
  static final DashboardController instance = Get.find<DashboardController>();

  final selectedIndex = 0.obs;
  final balance = "0.00".obs;
  final dashboardStatus = false.obs;
  final authService = Get.find<AuthService>();
  final dashboardRepo = DashboardRepositoryImpl();

  final Rx<UserModel> _userIndex = Rx(UserModel());
  UserModel get userIndex => _userIndex.value;
  set userIndex(UserModel user) => _userIndex.value = user;

  void onPageChanged(int index) {
    selectedIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    dashboard();
  }

  void dashboard() async {
    try {
      if (authService.getAuthentication()) {
        var response = await dashboardRepo.dashboard();
        if (response?['success'] != null) {
          log.d(response);
          final userData = UserModel.fromJson(response['success']['data']);
          _userIndex(userData);
        } else {
          log.d(response);
        }
      }
    } catch (ex) {
      log.d(ex);
    }
  }

  void transactions() async {

    
  }

}