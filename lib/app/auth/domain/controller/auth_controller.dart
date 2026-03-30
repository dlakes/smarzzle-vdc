import 'package:flutter/material.dart';
import 'package:smarzzle_app/app/auth/domain/state/auth_state.dart';
import 'package:smarzzle_app/app/dashboard/data/model/user_model.dart';
import 'package:smarzzle_app/app/dashboard/data/repository/dashboard_repo_impl.dart';
import 'package:smarzzle_app/app/dashboard/domain/controller/dashboard_controller.dart';
import 'package:smarzzle_app/services/auth_service.dart';
import 'package:smarzzle_app/services/get_storage.dart';
import 'package:smarzzle_app/services/logger_service.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/auth/data/repository/auth_repo_impl.dart';

class AuthController extends GetxController {

  final dashboardController = DashboardController.instance;
  final dashboardRepo = DashboardRepositoryImpl();
  final authRepo = AuthRepositoryImpl();
  final authService = Get.find<AuthService>();
  Rx<AuthState> state = Rx(AuthInitialState());
  Rx<String> uuidToken = Rx("");
  String get regToken => uuidToken.value;
  final Rx<String> _passToken = Rx("");
  String get passToken => _passToken.value;
  var loadingState = false.obs;

  final Rx<UserModel> _userIndex = Rx(UserModel());
  UserModel get userIndex => _userIndex.value;
  set userIndex(UserModel user) => _userIndex.value = user;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}

  void login(
    String email,
    String password,
  ) async {

    try {
      //state.value = LoginLoadingState();
      loadingState.value = true;
      //claer exsiting token
      storeData('token', '');

      if (loadingState.value) {
        
        var response = await authRepo.login({'email': email, 'password': password});
        log.d(response);

        if (response?['success'] != null) {
          loadingState.value = false;
          storeData('token', response['success']['token']);
          final authService = Get.find<AuthService>();
          authService.setAuthentication(true);
          dashboard();

          bool isBvnVerified = userIndex.user?.isBvnVerified ?? false;
          bool isNinVerified = userIndex.user?.isNinVerified ?? false;
          bool hasCompletedKyc = userIndex.user?.hasCompletedKyc ?? false;
          
          // Update the dashboard status if any of the verifications are true
          //if(hasCompletedKyc){
          if(hasCompletedKyc){
            Get.toNamed('/dashboard');
          }
          else{
            Get.toNamed('/dashboard_empty');
          }

          // if ((!isBvnVerified || !isNinVerified) || !hasCompletedKyc) {
          //     Get.toNamed('/dashboard_empty');
          // }
          // else{
          //     Get.toNamed('/dashboard');
          // }

          Get.snackbar(
            'Success', response?['success']['message'],
            backgroundColor: Color.fromARGB(255, 6, 178, 103),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );
        } else if (response?['error'] != null) {
          loadingState.value = false;
          Get.snackbar(
            'Error', response['error']['message'],
            backgroundColor: Color(0XFFB20610),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );
        } else {
          log.d(response);
          loadingState.value = false;
          Get.snackbar(
            'Error', "An error ocurred.",
            backgroundColor: Color(0XFFB20610),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );
        }
      }
    } catch (ex) {
      //state.value = LoginErrorState(errorMessage: ex.toString());
      //Get.isDialogOpen == true ? Get.close(1) : Get.closeAllSnackbars();
      log.d(ex.toString());
    }
  }

  void dashboard() async {
    try {
      if (authService.getAuthentication()) {
        var response = await dashboardRepo.dashboard();
        if (response?['success'] != null) {
          log.d(response);
          final userData = UserModel.fromJson(response['success']['data']);
          userIndex = userData;
        } else {
          log.d(response);
        }
      }
    } catch (ex) {
      log.d(ex);
    }
  }

  void resetPassword(String email) async {
      
      var response = await authRepo.resetPassword({'email': email});
      log.d(response);

      if (response?['success'] != null) {

          Get.snackbar(
            'Success', response?['success']['message'],
            backgroundColor: Color.fromARGB(255, 6, 178, 103),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );

          Get.toNamed('/create_password');
      }
      else if (response?['error'] != null) {
          Get.snackbar(
            'Error', response['error']['message'],
            backgroundColor: Color(0XFFB20610),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );
      }
      else{
        Get.snackbar(
            'Error', "An error ocurred.",
            backgroundColor: Color(0XFFB20610),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );
      }
  }

  void createPassword(String password, String token) async {

      var response = await authRepo.createPassword({'password': password, 'token': token, });
      log.d(response);

      if (response?['success'] != null) {

          Get.snackbar(
            'Success', response?['success']['message'],
            backgroundColor: Color.fromARGB(255, 6, 178, 103),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );

          Get.toNamed('/login');
      }
      else if (response?['error'] != null) {
          Get.snackbar(
            'Error', response['error']['message'],
            backgroundColor: Color(0XFFB20610),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );
      }
      else{
        Get.snackbar(
            'Error', "An error ocurred.",
            backgroundColor: Color(0XFFB20610),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );
      }
  }

}
