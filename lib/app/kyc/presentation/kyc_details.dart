import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/kyc/domain/controller/kyc_controller.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/app/register/domain/controller/register_controller.dart';
import 'package:smarzzle_app/app/register/domain/state/register_state.dart';
import 'package:pinput/pinput.dart';

class KycDetails extends StatefulWidget {
  @override
  _KycDetailsState createState() => _KycDetailsState();
}

String? validatePin(String? value) {
  if (value == null || value.length < 4) {
    return 'All fields are required';
  }
  return null;
}

class _KycDetailsState extends State<KycDetails> {
  final KycController kycController = Get.put(KycController());
  final RegisterController registerController = Get.put(RegisterController());
  final pinController = TextEditingController();
  final focusNode = FocusNode();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const focusedBorderColor = Colors.grey; // Color.fromRGBO(23, 171, 144, 1);
    const fillColor = Colors.white;
    const borderColor = Colors.grey;

    final defaultPinTheme = PinTheme(
      width: 60.sp,
      height: 60.sp,
      textStyle: const TextStyle(
        fontSize: 22,
        color:
            Color.fromARGB(255, 128, 152, 211), //Color.fromRGBO(30, 60, 87, 1),
      ),
      decoration: BoxDecoration(
        //borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
    );

    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 65.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  buildHeader(context),
                  SizedBox(height: 90.h),

                  // Padding(
                  //   padding: EdgeInsets.only(left: 40.w, right: 30.w),
                  //   child: Directionality(
                  //     // Specify direction if desired
                  //     textDirection: TextDirection.ltr,
                  //     child: Pinput(
                  //       length: 5,
                  //       controller: pinController,
                  //       focusNode: focusNode,
                  //       obscureText: true,
                  //       obscuringCharacter: '*',
                  //       androidSmsAutofillMethod:
                  //           AndroidSmsAutofillMethod.smsUserConsentApi,
                  //       listenForMultipleSmsOnAndroid: true,
                  //       defaultPinTheme: defaultPinTheme,
                  //       separatorBuilder: (index) => const SizedBox(width: 8),
                  //       validator: (value) {
                  //         return validatePin(value);
                  //       },
                  //       // onClipboardFound: (value) {
                  //       //   debuglog.d('onClipboardFound: $value');
                  //       //   pinController.setText(value);
                  //       // },
                  //       hapticFeedbackType: HapticFeedbackType.lightImpact,
                  //       onCompleted: (pin) {
                  //         debuglog.d('onCompleted: $pin');
                  //       },
                  //       onChanged: (value) {
                  //         debuglog.d('onChanged: $value');
                  //       },
                  //       cursor: Column(
                  //         mainAxisAlignment: MainAxisAlignment.end,
                  //         children: [
                  //           Container(
                  //             margin: const EdgeInsets.only(bottom: 9),
                  //             width: 22,
                  //             height: 1,
                  //             color: focusedBorderColor,
                  //           ),
                  //         ],
                  //       ),
                  //       focusedPinTheme: defaultPinTheme.copyWith(
                  //         decoration: defaultPinTheme.decoration!.copyWith(
                  //           borderRadius: BorderRadius.circular(8),
                  //           border: Border.all(color: focusedBorderColor),
                  //         ),
                  //       ),
                  //       submittedPinTheme: defaultPinTheme.copyWith(
                  //         decoration: defaultPinTheme.decoration!.copyWith(
                  //           color: fillColor,
                  //           borderRadius: BorderRadius.circular(19),
                  //           border: Border.all(color: focusedBorderColor),
                  //         ),
                  //       ),
                  //       errorPinTheme: defaultPinTheme.copyBorderWith(
                  //         border: Border.all(color: Colors.redAccent),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  // Padding(
                  //   padding: const EdgeInsets.only(top: 10.0, right: 25.0),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.end,
                  //     children: [
                  //       Obx(() {
                  //         if (kycController.state.value
                  //             is HideButtonState) {
                  //           return Padding(
                  //             padding: const EdgeInsets.only(right: 10.0),
                  //             child: Text(
                  //               'Resend in ${registerController.seconds.value} sec',
                  //               style: TextStyle(
                  //                 fontFamily: 'DMSans',
                  //                 fontWeight: FontWeight.normal,
                  //                 color: Color(0XFF4E4B66),
                  //               ),
                  //             ),
                  //           );
                  //         } else if (kycController.state.value
                  //             is ShowButtonState) {
                  //           return TextButton(
                  //             onPressed: () {
                  //               // Trigger resend OTP
                  //               registerController.switchView();
                  //             },
                  //             child: const Text(
                  //               "Resend OTP",
                  //               style: TextStyle(
                  //                 fontFamily: 'DMSans',
                  //                 color: Colors.blue,
                  //                 fontSize: 15,
                  //                 fontWeight: FontWeight.bold,
                  //               ),
                  //             ),
                  //           );
                  //         } else {
                  //           return SizedBox(); // Placeholder widget if neither state is matched
                  //         }
                  //       }),
                  //     ],
                  //   ),
                  // ),
                  
                  const SizedBox(height: 100),
                  Obx(() => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.0),
                        child: ElevatedButton(
                          onPressed: (registerController.loadingState.value)
                              ? null
                              : () {
                                  // Call the function to handle login
                                  focusNode.unfocus();
                                  formKey.currentState!.validate();
                                  kycController.postOtp(
                                      pinController.text);
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                (registerController.loadingState.value)
                                    ? AppColors.ash
                                    : Color(0XFF446BD0),
                            foregroundColor: Color.fromARGB(255, 239, 238, 238),
                            minimumSize: Size(400, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            textStyle: const TextStyle(fontSize: 20),
                          ),
                          child: (registerController.loadingState.value)
                              ? CircularProgressIndicator()
                              : const Text(
                                  "Proceed",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'DMSans',
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white, //Color(0XFFF28E48),
                                  ),
                                ),
                        ),
                      )),
                  const SizedBox(height: 40),
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     children: [
                  //       const Text(
                  //         "Already have an account?",
                  //         style: TextStyle(
                  //           fontFamily: 'DMSans',
                  //           fontWeight: FontWeight.normal,
                  //           color: AppColors.ash,
                  //         ),
                  //       ),
                  //       TextButton(
                  //         onPressed: () {
                  //           Get.toNamed('login');
                  //         },
                  //         child: const Text(
                  //           "Login",
                  //           style: TextStyle(
                  //             fontFamily: 'DMSans',
                  //             color: Colors.blue,
                  //             fontSize: 15,
                  //             fontWeight: FontWeight.bold,
                  //           ),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHeader(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: EdgeInsets.only(left: 20.w, bottom: 10.h),
        child: Text(
          "Register Your Account",
          textAlign: TextAlign.left,
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Text(
          "Register a free account and start your\nVirtual Dollar card journey with us.",
          textAlign: TextAlign.left,
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 16.sp,
            fontWeight: FontWeight.normal,
            color: Colors.black,
          ),
        ),
      )
    ]);
  }
}
