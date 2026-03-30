import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/settings/data/repository/settings_repo_impl.dart';
import 'package:smarzzle_app/app/settings/domain/state/settings_state.dart';
import 'package:smarzzle_app/services/logger_service.dart';

class SettingsController extends GetxController {
  static final SettingsController instance = Get.find<SettingsController>();
  Rx<SettingsState> state = Rx(SettingsInitialState());
  final settingsRepo = SettingsRepositoryImpl();

  @override
  void onInit() {
    super.onInit();
  }

  void updatePassword(String currentPass, String newPass) async {
    state.value = PasswordLoadingState();
    var response = await settingsRepo.updatePassword(
        {'current_password': currentPass, 'new_password': newPass});

    log.d(response);

    if (response?['success'] != null) {
      state.value = SettingsInitialState();
      Get.snackbar(
        'Success', response?['success']['message'],
        backgroundColor: Color.fromARGB(255, 6, 178, 103),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    } else {
      state.value = SettingsInitialState();
      Get.snackbar(
        'Error', response['error']['message'],
        backgroundColor: Color(0XFFB20610),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    }
  }

  void updatePIN(String currentPass, String newPass) async {
    state.value = PinLoadingState();

    var response = await settingsRepo
        .updatePIN({'current_pin': currentPass, 'new_pin': newPass});
    log.d(response);

    if (response?['success'] != null) {
      state.value = SettingsInitialState();
      Get.snackbar(
        'Success', response?['success']['message'],
        backgroundColor: Color.fromARGB(255, 6, 178, 103),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    } else {
      state.value = SettingsInitialState();
      Get.snackbar(
        'Error', response['error']['message'],
        backgroundColor: Color(0XFFB20610),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    }
  }
}
