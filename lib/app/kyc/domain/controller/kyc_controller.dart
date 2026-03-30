import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/kyc/data/repository/kyc_repo_impl.dart';
import 'package:smarzzle_app/app/kyc/domain/state/kyc_state.dart';
import 'package:smarzzle_app/services/logger_service.dart';

class KycController extends GetxController {
  Rx<KycState> state = Rx(KycInitialState());
  Rx<String> selectedOption = ''.obs;
  Rx<String> selectedOption2 = ''.obs;
  Rx<String> kycOption = ''.obs;
  Rx<String> kycMessage = ''.obs;
  Rx<bool> show = false.obs;
  var loadingState = false.obs;

  final List<String> optionList = ['Yes', 'No'];
  final List<String> kycList = ['BVN', 'NIN'];
  final kycRepo = KycRepositoryImpl();

  @override
  void onInit() {
    super.onInit();
  }

  void setSelectedOption(String status) {
    selectedOption.value = status;
  }

  void setSelectedOption2(String status) {
    selectedOption2.value = status;
  }

  void setKycOption(String status) {
    kycOption.value = status;
    show.value = true;
    kycMessage.value = 'Enter your $status';
  }

  void submitBVN(String bvn) async {
    //send bvn or nin
    loadingState.value = true;
    var response = null;

    if (kycOption.value == 'BVN') {
      response = await kycRepo.verifyBVN({'bvn': bvn});
      log.d(response);
    } else {
      response = await kycRepo.verifyNIN({'nin': bvn});
      log.d(response);
    }

    if (response?['success'] != null) {
      loadingState.value = false;
      //response = await kycRepo.verifyBVN({'bvn': bvn});

      Get.toNamed('/identity_verification');

      Get.snackbar(
        'Success', response?['success']['message'],
        backgroundColor: const Color.fromARGB(255, 6, 178, 103),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    } else if (response?['error'] != null) {
      loadingState.value = false;
      Get.snackbar(
        'Error', response['error']['message'],
        backgroundColor: const Color(0XFFB20610),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    } else {
      log.d(response);
      loadingState.value = false;
      Get.snackbar(
        'Error', "An error ocurred.",
        backgroundColor: const Color(0XFFB20610),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    }
    //Get.toNamed('/bvn_validation');
  }

  void postOtp(String otp) async {
    Get.toNamed('/kyc_details');
  }

  void finalizeKYC() async {
    var response = await kycRepo.finalizeKYC();
    Get.toNamed('/dashboard');
  }
}
