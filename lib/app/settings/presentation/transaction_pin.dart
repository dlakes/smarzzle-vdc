import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/settings/domain/controller/settings_controller.dart';
import 'package:smarzzle_app/app/settings/domain/state/settings_state.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:smarzzle_app/app/others/back_button_bar.dart';


class TransactionPin extends StatefulWidget {
  @override
  _TransactionPinState createState() => _TransactionPinState();
}

class _TransactionPinState extends State<TransactionPin> {
  final SettingsController controller = SettingsController.instance;
  final TextEditingController oldPIN = TextEditingController();
  final TextEditingController newPIN = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool isOldPin = false;
  bool isNewPin = false;

  void clear(){
    oldPIN.text = '';
    newPIN.text = '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // Prevent resizing when keyboard appears
      body: ListView(
        children: [
          DashboardBar(),
          BackButtonBar(title: 'Security Settings'),
          SizedBox(height: 15.0),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10.h),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Change your transaction pin\n',
                              style: TextStyle(
                                fontFamily: 'DMSans',
                                color: AppColors.textColor,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text:
                                  "Provide the details below to change your PIN",
                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Color(0XFFBBBBBB),
                                fontFamily: 'DMSans',
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

            
                    SizedBox(height: 20.h),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text(
                        "Old PIN",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: TextFormField(
                        controller: oldPIN,
                        obscureText: !isOldPin,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: '',
                          contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColors.ash),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: AppColors.primaryColor),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isOldPin
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            color: AppColors.ash,
                            onPressed: () {
                              setState(() {
                                isOldPin = !isOldPin;
                              });
                            },
                          ),
                        ),
                        inputFormatters: [
                            LengthLimitingTextInputFormatter(4),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
                      ),
                    ),
              
                    SizedBox(height: 20.h),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text(
                        "New PIN",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: TextFormField(
                        controller: newPIN,
                        obscureText: !isNewPin,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: '',
                          contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColors.ash),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: AppColors.primaryColor),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isNewPin
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            color: AppColors.ash,
                            onPressed: () {
                              setState(() {
                                isNewPin = !isNewPin;
                              });
                            },
                          ),
                        ),
                        inputFormatters: [
                            LengthLimitingTextInputFormatter(4),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
                      ),
                    ),
                  
                    SizedBox(height: 80.h),

                    Obx(() =>
  
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: ElevatedButton(
                        onPressed: (controller.state.value
                              is PinLoadingState)
                          ? null
                          :() {
                          // Call the function to handle login
                          if (_formKey.currentState?.validate() ?? false) {
                            //ApiService.handleLogin(emailTextController.text,
                            //   passwordTextController.text);
                            controller.updatePIN(oldPIN.text, newPIN.text);
                            clear();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: (controller.state.value is PasswordLoadingState)
                                ? AppColors.ash
                                : Color(0XFF446BD0),
                          foregroundColor: Color.fromARGB(255, 239, 238, 238),
                          minimumSize: Size(356, 60),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          textStyle: TextStyle(fontSize: 18.sp),
                        ),
                        child: (controller.state.value is PinLoadingState)
                          ? CircularProgressIndicator()
                          : Text(
                          "Change PIN",
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            //color: Colors.blue,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ),
                    //),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
