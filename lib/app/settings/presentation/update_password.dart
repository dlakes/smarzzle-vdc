import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/settings/domain/controller/settings_controller.dart';
import 'package:smarzzle_app/app/settings/domain/state/settings_state.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:smarzzle_app/app/others/back_button_bar.dart';

class UpdatePassword extends StatefulWidget {
  @override
  _UpdatePasswordState createState() => _UpdatePasswordState();
}

class _UpdatePasswordState extends State<UpdatePassword> {
  final SettingsController controller = SettingsController.instance;
  final TextEditingController currentPassword = TextEditingController();
  final TextEditingController newPassword = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isPasswordVisible = false;
  bool _isCheckedTop = false;
  bool _isCheckedBottom = false;

  void clear() {
    currentPassword.text = '';
    newPassword.text = '';
    confirmPassword.text = '';
  }

  String? confirmPIN(String? newPin, String? confirmPin) {
    if (newPin != confirmPin) {
      return 'New PIN and Confirm PIN must be the same';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
                SizedBox(height: 10.h),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Password\n',
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            color: AppColors.textColor,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: "Change your password",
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
                _buildPasswordInputField(
                  label: "Current Password",
                  controller: currentPassword,
                  isVisible: _isPasswordVisible,
                  toggleVisibility: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                _buildPasswordInputField(
                  label: "New Password",
                  controller: newPassword,
                  isVisible: _isCheckedTop,
                  toggleVisibility: () {
                    setState(() {
                      _isCheckedTop = !_isCheckedTop;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                _buildPasswordInputField(
                  label: "Confirm New Password",
                  controller: confirmPassword,
                  isVisible: _isCheckedBottom,
                  toggleVisibility: () {
                    setState(() {
                      _isCheckedBottom = !_isCheckedBottom;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 80.h),
                Obx(
                  () => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: ElevatedButton(
                      onPressed: (controller.state.value
                              is PasswordLoadingState)
                          ? null
                          : () {
                              if (_formKey.currentState?.validate() ?? false) {
                                final error = confirmPIN(
                                    newPassword.text, confirmPassword.text);
                                if (error != null) {
                                  Get.snackbar('Error', error,
                                      backgroundColor: Colors.red,
                                      colorText: Colors.white);
                                } else {
                                  controller.updatePassword(
                                      currentPassword.text, newPassword.text);
                                  clear();
                                }
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            (controller.state.value is PasswordLoadingState)
                                ? AppColors.ash
                                : Color(0XFF446BD0),
                        foregroundColor: Color.fromARGB(255, 239, 238, 238),
                        minimumSize: Size(356, 60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        textStyle: TextStyle(fontSize: 18.sp),
                      ),
                      child: (controller.state.value is PasswordLoadingState)
                          ? CircularProgressIndicator()
                          : Text(
                              "Change PIN",
                              style: TextStyle(
                                fontFamily: 'DMSans',
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Padding _buildPasswordInputField({
    required String label,
    required TextEditingController controller,
    required bool isVisible,
    required VoidCallback toggleVisibility,
    required String? Function(String?) validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'DMSans',
              color: AppColors.textColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.normal,
            ),
          ),
          TextFormField(
            controller: controller,
            obscureText: !isVisible,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: '',
              contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.ash),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.primaryColor),
              ),
              suffixIcon: IconButton(
                icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off),
                color: AppColors.ash,
                onPressed: toggleVisibility,
              ),
            ),
            validator: validator,
          ),
        ],
      ),
    );
  }
}
