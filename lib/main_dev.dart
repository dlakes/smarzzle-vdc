import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_empty.dart';
import 'package:smarzzle_app/app/kyc/presentation/kyc_starter.dart';
import 'package:smarzzle_app/app/others/splash_screen.dart';
import 'package:smarzzle_app/core/appbinding/dependency_injection.dart';
import 'package:smarzzle_app/routes/app_router.dart';
import 'package:smarzzle_app/routes/route_constants.dart';
import 'package:smarzzle_app/core/appbinding/app_binding.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:device_preview/device_preview.dart';
import 'package:smarzzle_app/services/auth_service.dart';

void main() async {
  // Set the status bar color before running the app
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
    statusBarColor: AppColors.primaryColor, // Change this to the desired color
  ));
  
  WidgetsFlutterBinding.ensureInitialized();  // Ensure plugins are initialized
  await GetStorage.init();
  await Get.putAsync(() => AuthService().init());

  //Inject
  DependencyInjection.init();
  
  runApp(
    DevicePreview(
      enabled: true, //!kReleaseMode,
      builder: (context) => MyApp(), // Wrap your app
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(412, 869),
        minTextAdapt: true,
        builder: (context, child) => GetMaterialApp(
              enableLog: true,
              defaultTransition: Transition.fade,
              debugShowCheckedModeBanner: true,
              opaqueRoute: Get.isOpaqueRouteDefault,
              popGesture: Get.isPopGestureEnable,
              initialRoute: MyAppRouteConstants.splashRouteName,
              initialBinding: SmarzzleAppBinding(),
              title: 'Smarzzle App',
              // theme: ThemeData(
              //   fontFamily: 'Inter',
              //   //primarySwatch: AppColors.textColor,
              //   primaryColor: AppColors.primaryColor,
              // ),
              getPages: AppPages.routes,
              //home: SplashScreen(),
              home: DashboardEmpty(),
              //Device Preview
              useInheritedMediaQuery: true,
              locale: DevicePreview.locale(context),
              builder: DevicePreview.appBuilder,
            ));
  }

}