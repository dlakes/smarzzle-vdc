import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/app/register/domain/controller/register_controller.dart';
import 'package:smarzzle_app/app/register/domain/state/register_state.dart';
import 'package:pinput/pinput.dart';

class SetPin extends StatefulWidget {
  @override
  _SetPinState createState() => _SetPinState();
}

String? validatePin(String? value) {
  if (value == null || value.length < 4) {
    return 'All fields are required';
  }
  return null;
}

String? confirmPIN(String? newPin, String? confirmPin) {
  if (newPin != confirmPin) {
    return 'New PIN and Confirm PIN must be the same';
  }
  return null;
}

class _SetPinState extends State<SetPin> {
  final RegisterController registerController = Get.put(RegisterController());
  final newPinController = TextEditingController();
  final confirmPinController = TextEditingController();
  final focusNode1 = FocusNode();
  final focusNode2 = FocusNode();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    newPinController.dispose();
    confirmPinController.dispose();
    focusNode1.dispose();
    focusNode2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                  Padding(
                      padding: EdgeInsets.only(left: 40.w, bottom: 10.h),
                      child: Text("Enter New PIN",
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            color: AppColors.textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ))),
                  customPinInput(context, newPinController, focusNode1),
                  SizedBox(height: 40.h),
                  Padding(
                      padding: EdgeInsets.only(left: 40.w, bottom: 10.h),
                      child: Text("Confirm PIN",
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            color: AppColors.textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ))),
                  customPinInput(context, confirmPinController, focusNode2),
                  const SizedBox(height: 100),
                  Obx(() => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.0),
                        child: ElevatedButton(
                          onPressed: (registerController.loadingState.value)
                              ? null
                              : () {
                                  focusNode1.unfocus();
                                  focusNode2.unfocus();
                                  if (formKey.currentState!.validate()) {
                                    final newPin = newPinController.text;
                                    final confirmPin =
                                        confirmPinController.text;
                                    final error =
                                        confirmPIN(newPin, confirmPin);
                                    if (error != null) {
                                      Get.snackbar('Error', error,
                                          backgroundColor: Colors.red,
                                          colorText: Colors.white);
                                    } else {
                                      // Proceed with your logic here
                                      registerController
                                          .setPin(newPinController.text);
                                    }
                                  }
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
                                  "Create PIN",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'DMSans',
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      )),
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
          "Create PIN",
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
          "Set up a four-digit PIN to carry out transactions\non your account.",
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

  Widget customPinInput(BuildContext context, TextEditingController controller,
      FocusNode focusNode) {
    const focusedBorderColor = Colors.grey;
    const fillColor = Colors.white;
    const borderColor = Colors.grey;

    final defaultPinTheme = PinTheme(
      width: 60.sp,
      height: 60.sp,
      textStyle: const TextStyle(
        fontSize: 22,
        color: Color.fromARGB(255, 128, 152, 211),
      ),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
      ),
    );

    return Padding(
      padding: EdgeInsets.only(left: 40.w, right: 30.w),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Pinput(
          length: 4,
          controller: controller,
          focusNode: focusNode,
          obscureText: true,
          obscuringCharacter: '*',
          androidSmsAutofillMethod: AndroidSmsAutofillMethod.smsUserConsentApi,
          listenForMultipleSmsOnAndroid: true,
          defaultPinTheme: defaultPinTheme,
          separatorBuilder: (index) => const SizedBox(width: 25),
          validator: (value) {
            return validatePin(value);
          },
          onCompleted: (pin) {
            //debuglog.d('onCompleted: $pin');
          },
          onChanged: (value) {
            //debuglog.d('onChanged: $value');
          },
          cursor: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 9),
                width: 22,
                height: 1,
                color: focusedBorderColor,
              ),
            ],
          ),
          focusedPinTheme: defaultPinTheme.copyWith(
            decoration: defaultPinTheme.decoration!.copyWith(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: focusedBorderColor),
            ),
          ),
          submittedPinTheme: defaultPinTheme.copyWith(
            decoration: defaultPinTheme.decoration!.copyWith(
              color: fillColor,
              borderRadius: BorderRadius.circular(19),
              border: Border.all(color: focusedBorderColor),
            ),
          ),
          errorPinTheme: defaultPinTheme.copyBorderWith(
            border: Border.all(color: Colors.redAccent),
          ),
        ),
      ),
    );
  }
}
