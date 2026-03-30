import 'package:get/get.dart';
import 'package:smarzzle_app/app/card/presentation/card_starter.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_empty.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/transaction_lists.dart';
import 'package:smarzzle_app/app/kyc/presentation/bvn_validation.dart';
import 'package:smarzzle_app/app/kyc/presentation/identity_verification.dart';
import 'package:smarzzle_app/app/kyc/presentation/kyc_details.dart';
import 'package:smarzzle_app/app/kyc/presentation/kyc_question.dart';
import 'package:smarzzle_app/app/register/presentation/set_pin.dart';
import 'package:smarzzle_app/app/kyc/presentation/kyc_starter.dart';
import 'package:smarzzle_app/app/kyc/presentation/bvn_screen.dart';
import 'package:smarzzle_app/middleware/auth_guard.dart';
import 'route_constants.dart';
import 'package:smarzzle_app/app/others/splash_screen.dart';
import 'package:smarzzle_app/app/others/landing.dart';
import 'package:smarzzle_app/app/auth/presentation/login.dart';
import 'package:smarzzle_app/app/reset_password/presentation/create_password.dart';
import 'package:smarzzle_app/app/reset_password/presentation/forgot_password.dart';
import 'package:smarzzle_app/app/register/presentation/account.dart';
import 'package:smarzzle_app/app/register/presentation/address.dart';
import 'package:smarzzle_app/app/register/presentation/email.dart';
import 'package:smarzzle_app/app/register/presentation/otp.dart';
import 'package:smarzzle_app/app/register/presentation/username.dart';
import 'package:smarzzle_app/app/dashboard/presentation/index.dart';
import 'package:smarzzle_app/app/dashboard/presentation/dashboard_screen2.dart';

// This is simple and will allow you use nested navigation
class AppPages {
  AppPages._();

  static final routes = [
    GetPage(
      name: MyAppRouteConstants.splashRouteName,
      page: () => SplashScreen(),
      // binding: BindingsBuilder(
      //   () {
      //     Get.put(GwongWeatherRepository());
      //   },
      // ),
    ),
    GetPage(
      name: MyAppRouteConstants.landingRouteName,
      page: () => Landing(),
    ),
    GetPage(
      name: MyAppRouteConstants.loginRouteName,
      page: () => Login(),
      // binding: BindingsBuilder(() {
      //   Get.lazyPut<AuthController>(() => AuthController());
      // }),
    ),
    GetPage(
      name: MyAppRouteConstants.forgotPasswordRouteName,
      page: () => ForgotPassword(),
    ),
    GetPage(
      name: MyAppRouteConstants.createPasswordRouteName,
      page: () => CreatePassword(),
    ),
    GetPage(
      name: MyAppRouteConstants.registerEmailRouteName,
      page: () => RegisterEmail(),
    ),
    GetPage(
      name: MyAppRouteConstants.registerOtpRouteName,
      page: () => RegisterOtp(),
    ),
    GetPage(
      name: MyAppRouteConstants.registerAccountRouteName,
      page: () => RegisterAccount(),
    ),
    GetPage(
      name: MyAppRouteConstants.registerAddressRouteName,
      page: () => RegisterAddress(),
    ),
    GetPage(
      name: MyAppRouteConstants.registerUsernameRouteName,
      page: () => RegisterUsername(),
    ),
    GetPage(
      name: MyAppRouteConstants.setPinRouteName,
      page: () => SetPin(),
    ),
    GetPage(
      name: MyAppRouteConstants.dashboardRouteName,
      page: () => Dashboard(),
      middlewares: [
        AuthGuard(), // Add the middleware here
      ],
    ),
    GetPage(
      name: MyAppRouteConstants.dashboardEmptyRouteName,
      page: () => DashboardEmpty(),
      middlewares: [
        AuthGuard(), // Add the middleware here
      ],
    ),
    GetPage(
      name: MyAppRouteConstants.dashboard2RouteName,
      page: () => DashboardScreen2(),
      middlewares: [
        AuthGuard(), // Add the middleware here
      ],
    ),
    GetPage(
      name: MyAppRouteConstants.cardStarterRouteName,
      page: () => CardStarter(),
      middlewares: [
        AuthGuard(), // Add the middleware here
      ],
    ),
    GetPage(
      name: MyAppRouteConstants.transactionListRouteName,
      page: () => TransactionList(),
      middlewares: [
        AuthGuard(), // Add the middleware here
      ],
    ),
    GetPage(
      name: MyAppRouteConstants.kycStarterRouteName,
      page: () => KycStarterScreen(),
      middlewares: [
        //AuthGuard(), // Add the middleware here
      ],
    ),
    GetPage(
      name: MyAppRouteConstants.kycQuestionRouteName,
      page: () => KycQuestion(),
      middlewares: [
        //AuthGuard(), // Add the middleware here
      ],
    ),
    GetPage(
      name: MyAppRouteConstants.bvnScreenRouteName,
      page: () => BvnScreen(),
      middlewares: [
        //AuthGuard(), // Add the middleware here
      ],
    ),
    GetPage(
      name: MyAppRouteConstants.bvnValidationRouteName,
      page: () => BvnValidation(),
      middlewares: [
        //AuthGuard(), // Add the middleware here
      ],
    ),
    GetPage(
      name: MyAppRouteConstants.kycDetailsRouteName,
      page: () => KycDetails(),
      middlewares: [
        //AuthGuard(), // Add the middleware here
      ],
    ),
    GetPage(
      name: MyAppRouteConstants.identityVerificationRouteName,
      page: () => IdentityVerification(),
      middlewares: [
        AuthGuard(), // Add the middleware here
      ],
    ),
  ];
}
