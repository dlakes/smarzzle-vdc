//import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smarzzle_app/app/auth/domain/controller/auth_controller.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_empty.dart';
import 'package:smarzzle_app/app/dashboard/presentation/dashboard_screen1.dart';
import 'package:smarzzle_app/core/appbinding/dependency_injection.dart';
import 'package:smarzzle_app/routes/app_router.dart';
import 'package:smarzzle_app/routes/route_constants.dart';
import 'package:smarzzle_app/app/others/splash_screen.dart';
import 'package:smarzzle_app/core/appbinding/app_binding.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:smarzzle_app/services/auth_service.dart';

void main() async {

  // Set the status bar color before running the app
  WidgetsFlutterBinding.ensureInitialized(); // Ensure plugins are initialized
  //await Firebase.initializeApp();
  await GetStorage.init();
  await Get.putAsync(() => AuthService().init());

  //Inject
  DependencyInjection.init();

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: AppColors.primaryColor, // Change this to the desired color
  ));


  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    const MyApp(),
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
          enableLog: false,
          defaultTransition: Transition.fade,
          debugShowCheckedModeBanner: false,
          opaqueRoute: Get.isOpaqueRouteDefault,
          popGesture: Get.isPopGestureEnable,
          initialRoute: MyAppRouteConstants.splashRouteName,
          title: 'Smarzzle App',
          // theme: ThemeData(
          //   fontFamily: 'Inter',
          //   //primarySwatch: AppColors.textColor,
          //   primaryColor: AppColors.primaryColor,
          // ),
          getPages: AppPages.routes,
          home: SplashScreen(),
          //home: DashboardEmpty(),
        )
    );
  }
}
