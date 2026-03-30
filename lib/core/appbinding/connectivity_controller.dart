import 'dart:async';
import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart';
import 'package:smarzzle_app/services/logger_service.dart';

class ConnectivityController extends GetxController {

  static final ConnectivityController instance =
      Get.find<ConnectivityController>();
  StreamSubscription? _connectivityListenerSubscription;
  final BehaviorSubject<bool> _connectivityStreamController =
      BehaviorSubject.seeded(false);

  final RxBool _isConnected = false.obs;

  bool get connected => _isConnected.value;

  @override
  void onReady() {
    super.onReady();
    init();
  }

  void init() {
    _connectivityListenerSubscription ??=
        Connectivity().onConnectivityChanged.listen((event) {
          
      switch (event) {
        case ConnectivityResult.bluetooth:
        case ConnectivityResult.wifi:
        case ConnectivityResult.ethernet:
        case ConnectivityResult.mobile:
        case ConnectivityResult.vpn:
        case ConnectivityResult.other:
          return _setConnectivity(true);
        case ConnectivityResult.none:
          return _setConnectivity(false);
      }
   
    });
  }

  void _setConnectivity(bool connected) {
    _connectivityStreamController.add(connected);
    _isConnected.value = connected;
    if (connected) {
      log.d('Connected');
      log.d('Connected to internet');

      Get.snackbar(
        'Success', "Internet available",
        backgroundColor: Color.fromARGB(255, 6, 178, 103),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
      
    } else {
      log.d('Disconnected');
      log.d(' Disconnected from internet');
      Get.snackbar(
            'Error', "No internet connection",
            backgroundColor: Color(0XFFB20610),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );
    }
    update();
  }

  @override
  void dispose() {
    _connectivityStreamController.close();
    _connectivityListenerSubscription?.cancel();
    super.dispose();
  }

    Future<void> checkConnectivity() async {

    log.d("got here checkConnectivity()");

    final ConnectivityResult connectivityResult = await (Connectivity().checkConnectivity());

    if (connectivityResult == ConnectivityResult.mobile) {
      // Mobile network available.
      Get.snackbar(
        'Success', "Internet available",
        backgroundColor: Color.fromARGB(255, 6, 178, 103),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );

    } 
    else if (connectivityResult == ConnectivityResult.wifi) {
        // Wifi network available.
       Get.snackbar(
        'Success', "Internet available",
        backgroundColor: Color.fromARGB(255, 6, 178, 103),
        colorText: Colors.white,
        //snackPosition: SnackPosition.BOTTOM
      );
    } 
    else if (connectivityResult == ConnectivityResult.none) {
      // No available network types
       Get.snackbar(
            'Error', "No internet connection",
            backgroundColor: Color(0XFFB20610),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );
    }
    else{
      log.d(connectivityResult);
      Get.snackbar(
            'Error', "No internet connection",
            backgroundColor: Color(0XFFB20610),
            colorText: Colors.white,
            //snackPosition: SnackPosition.BOTTOM
          );
    }
  }

}
