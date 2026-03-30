import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/routes/route_constants.dart';
import 'package:smarzzle_app/services/auth_service.dart';

class AuthGuard extends GetMiddleware {
  final authService = Get.find<AuthService>();

  @override
  RouteSettings? redirect(String? route) {
    return authService.isPremium.value
        ? null
        : const RouteSettings(name: MyAppRouteConstants.loginRouteName);
  }
}
