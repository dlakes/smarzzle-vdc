import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/register/domain/controller/register_controller.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterAccount extends StatefulWidget {
  @override
  _RegisterAccountState createState() => _RegisterAccountState();
}

class _RegisterAccountState extends State<RegisterAccount> {
  final TextEditingController firstNameTextController = TextEditingController();
  final TextEditingController lastNameTextController = TextEditingController();
  final TextEditingController passwordTextController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final RegisterController registerController = Get.put(RegisterController());

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1960),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null && pickedDate != DateTime.now()) {
      setState(() {
        _dateController.text = pickedDate.toString().substring(0, 10);
      });
    }
  }

  // String? validateStrongPassword(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Please enter your password';
  //   }

  //   // Check if the password contains at least one uppercase letter
  //   if (!value.contains(RegExp(r'[A-Z]'))) {
  //     return 'Password must contain at least one uppercase letter';
  //   }

  //   // Check if the password contains at least one lowercase letter
  //   if (!value.contains(RegExp(r'[a-z]'))) {
  //     return 'Password must contain at least one lowercase letter';
  //   }

  //   // Check if the password contains at least one digit
  //   if (!value.contains(RegExp(r'[0-9]'))) {
  //     return 'Password must contain at least one digit';
  //   }

  //   // Check if the password contains at least one special character
  //   if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
  //     return 'Password must contain at least one special character';
  //   }

  //   // Check if the password length is at least 8 characters
  //   if (value.length < 8) {
  //     return 'Password must be at least 8 characters long';
  //   }

  //   // If all checks pass, return null to indicate a valid password
  //   return null;
  // }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isPasswordVisible = false;
  bool isCheckedTop = false;
  bool isCheckedBottom = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // Prevent resizing when keyboard appears
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 65.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 20.w, bottom: 5.h),
                    child: Text(
                      "Register Your Account",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Register a free account and start your \nVirtual Dollar card journey with us.",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(height: 50.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text("First Name",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.normal,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextFormField(
                      controller: firstNameTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Enter your firstname',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.ash),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primaryColor),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your first name';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text("Last Name",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.normal,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextFormField(
                      controller: lastNameTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Enter your last name',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.ash),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primaryColor),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your first name';
                        }
                        return null;
                      },
                    ),
                  ),

                  SizedBox(height: 10.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Password",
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
                      controller: passwordTextController,
                      obscureText: !_isPasswordVisible,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Enter your passowrd',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.ash),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primaryColor),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          color: AppColors.ash,
                          onPressed: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }

                        // Check if the password contains at least one uppercase letter
                        if (!value.contains(RegExp(r'[A-Z]'))) {
                          return 'Password must contain at least one uppercase letter';
                        }

                        // Check if the password contains at least one lowercase letter
                        if (!value.contains(RegExp(r'[a-z]'))) {
                          return 'Password must contain at least one lowercase letter';
                        }

                        // Check if the password contains at least one digit
                        if (!value.contains(RegExp(r'[0-9]'))) {
                          return 'Password must contain at least one digit';
                        }

                        // Check if the password contains at least one special character
                        if (!value
                            .contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
                          return 'Password must contain at least one special character';
                        }

                        // Check if the password length is at least 8 characters
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters long';
                        }

                        // If all checks pass, return null to indicate a valid password
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Date of Birth",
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
                      controller: _dateController,
                      onTap: () {
                        _selectDate(context);
                      },
                      readOnly: true,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Select your Date of Birth',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.ash),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primaryColor),
                        ),
                        suffixIcon: GestureDetector(
                          onTap: () {
                            // Handle calendar icon tap event here
                            _selectDate(context);
                          },
                          child: Icon(
                            Icons.calendar_today,
                            color:
                                AppColors.ash, // Customize icon color if needed
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Select your Date of Birth';
                        }
                        return null;
                      },
                    ),
                  ),

                  SizedBox(height: 100.h),

                  Padding(
                    padding: EdgeInsets.only(left: 10.0),
                    child: SizedBox(
                      height: 20,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: isCheckedTop,
                            onChanged: (bool? value) {
                              setState(() {
                                isCheckedTop = value ?? false;
                              });
                            },
                            activeColor: AppColors.ash,
                            checkColor: AppColors.primaryColor,
                            side: BorderSide(
                              color: AppColors.ash, // Set the border color here
                              width: 1.0, // Set the border width here
                              style: BorderStyle
                                  .solid, // Set the border style here
                            ),
                          ),
                          Text('I certify that I am 18 years of age or older.',
                              style: TextStyle(
                                fontFamily: 'DMSans',
                                color: AppColors.textColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.normal,
                              )),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 15.h),

                  Padding(
                    padding: EdgeInsets.only(left: 10.0),
                    child: SizedBox(
                      height: 20,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: isCheckedBottom,
                            onChanged: (bool? value) {
                              setState(() {
                                isCheckedBottom = value ?? false;
                              });
                            },
                            activeColor: AppColors.ash,
                            checkColor: AppColors.primaryColor,
                            side: BorderSide(
                              color: AppColors.ash, // Set the border color here
                              width: 1.0, // Set the border width here
                              style: BorderStyle
                                  .solid, // Set the border style here
                            ),
                          ),
                          Text(
                            'I accept the terms of use and privacy policy.',
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              color: AppColors.textColor,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),

                  Obx(()  => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: ElevatedButton(
                      onPressed: (registerController.loadingState.value)
                              ? null
                              : () {
                        // Call the function to handle login
                        if (_formKey.currentState?.validate() ?? false) {
                          if (!isCheckedTop) {
                            Get.snackbar(
                              'Error',
                              'Kindly check to certify you are above 18 years to proceed.',
                              backgroundColor: Color(0XFFB20610),
                              colorText: Colors.white,
                              //snackPosition: SnackPosition.BOTTOM
                            );
                          } else if (!isCheckedBottom) {
                            Get.snackbar(
                              'Error',
                              'Kindly check terms and privacy to proceed.',
                              backgroundColor: Color(0XFFB20610),
                              colorText: Colors.white,
                              //snackPosition: SnackPosition.BOTTOM
                            );
                          } else {
                            Get.toNamed('/register_address', arguments: {
                              'email': Get.arguments['email'],
                              'otp': Get.arguments['otp'],
                              'firstname': firstNameTextController.text,
                              'lastname': lastNameTextController.text,
                              'password': passwordTextController.text,
                              'dob': _dateController.text,
                            });
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: (registerController.loadingState.value)
                                    ? AppColors.ash
                                    : Color(0XFF446BD0),
                        foregroundColor: Color.fromARGB(255, 239, 238, 238),
                        minimumSize: Size(356, 60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        textStyle: TextStyle(fontSize: 18.sp),
                      ),
                      child: (registerController.loadingState.value)
                              ? CircularProgressIndicator()
                              : Text(
                        "Proceed",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          //color: Colors.blue,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
              ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
