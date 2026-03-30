import 'package:flutter/material.dart';
import 'package:smarzzle_app/app/register/domain/state/register_state.dart';
import 'package:smarzzle_app/services/get_storage.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'package:smarzzle_app/app/register/data/repository/register_repo_impl.dart';
import 'package:smarzzle_app/services/logger_service.dart';

class RegisterController extends GetxController {
  //final authRepo = RegisterRepository();

  Rx<String> selectedCountry = ''.obs;
  final List<String> countryList = [
    'Nigeria',
  ];

  Rx<String> selectedStates = ''.obs;
  final List<String> nigeriaStates = [
  "Abia",
  "Adamawa",
  "Akwa Ibom",
  "Anambra",
  "Bauchi",
  "Bayelsa",
  "Benue",
  "Borno",
  "Cross River",
  "Delta",
  "Ebonyi",
  "Edo",
  "Ekiti",
  "Enugu",
  "FCT - Abuja",
  "Gombe",
  "Imo",
  "Jigawa",
  "Kaduna",
  "Kano",
  "Katsina",
  "Kebbi",
  "Kogi",
  "Kwara",
  "Lagos",
  "Nasarawa",
  "Niger",
  "Ogun",
  "Ondo",
  "Osun",
  "Oyo",
  "Plateau",
  "Rivers",
  "Sokoto",
  "Taraba",
  "Yobe",
  "Zamfara"
];

  Rx<RegisterState> state = Rx(AuthInitialState());

  Rx<String> uuidToken = Rx("");
  String get regToken => uuidToken.value;

  final Rx<String> _passToken = Rx("");
  String get passToken => _passToken.value;

  var loadingState = false.obs;

  RxInt seconds = 60.obs;
  late Timer _timer;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    _timer.cancel();
    super.onClose();
  }

  void changeCountry(item) {
    selectedCountry.value = item;
  }

  void setSelectedCountry(String status) {
    selectedCountry.value = status;
  }

  void changeState(item) {
    selectedStates.value = item;
  }

  void setSelectedStates(String status) {
    selectedStates.value = status;
  }

  void tiggerCountDown() async {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (seconds.value > 0) {
        seconds.value--;

        if (seconds.value == 0) {
          state.value = ShowButtonState();
        }
      } else {
        _timer.cancel();
      }
    });
  }

  void postEmail(String email) async {
    loadingState.value = true;
    //state.value = LoadingState();
    //state.value = HideButtonState();

    tiggerCountDown();

    var response =
        await RegisterRepositoryImpl().emailValidate({'email': email});

        log.d(response);

    if (response?['success'] != null) {
      //log.d("success");
      loadingState.value = false;
      Get.snackbar(
        'Success', "An OTP has been sent to your email for verfication.",
        backgroundColor: Color.fromARGB(255, 6, 178, 103),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
      Get.toNamed('/register_otp', arguments: email);
    } else {
      //log.d("error");
      loadingState.value = false;
      Get.snackbar(
        'Error', response['error']['message'],
        backgroundColor: Color(0XFFB20610),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    }
  }

  void postOtp(String otp, String email) async {
    loadingState.value = true;

    log.d("loadingState =================");
    log.d(loadingState.value);

    Future.delayed(Duration(seconds: 5), () {
    });

    //call endpoints
    var response = await RegisterRepositoryImpl()
        .otpValidate({'email': email, 'otp': otp});

    if (response?['success'] != null) {
      tiggerCountDown();
      loadingState.value = false;
      Get.snackbar(
        'Success', "OTP validated successfully.",
        backgroundColor: Color.fromARGB(255, 6, 178, 103),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
      Get.toNamed('/register_account', arguments: {'email': email, 'otp': otp});
    } else {
      //log.d("error");
      loadingState.value = false;
      Get.snackbar(
        'Error', response['error']['message'],
        backgroundColor: Color(0XFFB20610),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );

      log.d("loadingState *******************");
      log.d(loadingState.value);
    }
  }

  void switchView() async {
    seconds.value = 60;
    state.value = HideButtonState();
    tiggerCountDown();
  }

  void postTag(dynamic input, String tag) async {
  
    loadingState.value = true;
    var response = await RegisterRepositoryImpl().register({
      'email': input['email'],
      'otp': input['otp'],
      'firstname': input['firstname'],
      'lastname': input['lastname'],
      'password': input['password'],
      'dob': input['dob'],
      'country': input['country'],
      'address': input['address'],
      'state': input['state'],
      'postal_code': input['postal_code'],
      'username': tag,
    });

    if (response?['success'] != null) {
      //log.d("success");
      loadingState.value = false;
      Get.snackbar(
        'Success', "Account registered successfully.",
        backgroundColor: Color.fromARGB(255, 6, 178, 103),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
      //
      //set global token
      storeData('token', response['success']['token']);
      //go to dashboard
      Get.toNamed('/set_pin');
    } else {
      loadingState.value = false;
      Get.snackbar(
        'Error', response['error']['message'],
        backgroundColor: Color(0XFFB20610),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    }
  }

  void setPin(String pin) async {
    loadingState.value = true;

    var response = await RegisterRepositoryImpl().setPin({
      'pin': pin,
    });

    if (response?['success'] != null) {
      loadingState.value = false;
      //go to dashboard
      Get.toNamed('/dashboard');
    } else {
      loadingState.value = false;
      Get.snackbar(
        'Error', response['error']['message'],
        backgroundColor: Color(0XFFB20610),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    }
  }

  void navigateToUserName(
    String email,
    String otp,
    String firstname,
    String lastname,
    String password,
    String dob,
    //required String country,
    String address,
    //String state,
    String postal_code,
  ) {

     Get.toNamed('/register_username', arguments: {
        'email': email,
        'otp': otp,
        'firstname': firstname,
        'lastname': lastname,
        'password': password,
        'dob': dob,
        'country': selectedCountry.value,
        'address': address,
        'state': selectedStates.value,
        'postal_code': postal_code
      });
  }
}
