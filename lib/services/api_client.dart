import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smarzzle_app/services/app_exception.dart';
import 'package:smarzzle_app/services/logger_service.dart';
import 'dart:async';
import 'dart:io';

class ApiClient extends GetConnect {

  late String token;
  late String liveUrl = "http://ec2-3-69-231-120.eu-central-1.compute.amazonaws.com/api/v1";


  ApiClient() {
    token = GetStorage().read('token') ?? '';
  }

  @override
  void onInit() {
  }

  Future<dynamic> getRequest(String path) async {
    try {
      final response = await get(
        liveUrl+path,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ).timeout(const Duration(seconds: 60), onTimeout: () {
        throw AppException(message: 'Timeout Exception');
        //throw TimeoutException('Connection Timeout');
      });

      log.d('TOKEN: $token');
      log.d('URL: $liveUrl+$path');
      log.d('RESPONSE BODY'); 
      log.d(response.body);
      log.d('RESPONSE CODE'); 
      log.d(response.statusCode);
      
      return response.body;

    } on TimeoutException catch (err) {
      log.d('TimeOut Exception ${err.toString()}');
      throw AppException(message: 'Connection Timeout');
    } on SocketException catch (_) {
      throw AppException(message: 'No Internet Connection');
    } on FormatException catch (err) {
      log.d('Format Exception ${err.toString()}');
      throw AppException(message: 'An error occurred, try again later');
    } catch (err) {
      log.d('Catch Error $err');
      throw AppException(message: 'An error occurred, try again later');
      // return ApiFailureResponse(
      //   statusCode: 500,
      //   data: err.toString(),
      // );
    }
  }

  Future<dynamic> postRequest(String path, dynamic body) async {

    try {
      final response = await post(
       liveUrl+path,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body,
      ).timeout(const Duration(seconds: 60), onTimeout: () {
        throw AppException(message: 'Timeout Exception');
        //throw TimeoutException('Connection Timeout');
      });

      log.d('TOKEN: $token');
      log.d('URL: $liveUrl+$path');
      log.d('PAYLOAD: $body');
      log.d('RESPONSE BODY'); 
      log.d(response.body);
      log.d('RESPONSE CODE'); 
      log.d(response.statusCode);

      return response.body;

    }on TimeoutException catch (err) {
      log.d('TimeOut Exception ${err.toString()}');
      throw AppException(message: 'Connection Timeout');
    } on SocketException catch (_) {
      throw AppException(message: 'No Internet Connection');
    } on FormatException catch (err) {
      log.d('Format Exception ${err.toString()}');
      throw AppException(message: 'An error occurred, try again later');
    } catch (err) {
      log.d('Catch Error $err');
      log.d('Format Exception ${err.toString()}');
      throw AppException(message: 'An error occurred, try again later');
      // return ApiFailureResponse(
      //   statusCode: 500,
      //   data: err.toString(),
      // );
    }
  }
}
