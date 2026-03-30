import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:smarzzle_app/app/auth/domain/state/auth_state.dart';
import 'package:smarzzle_app/app/auth/domain/controller/auth_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Login extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<Login> {

  final authController = Get.find<AuthController>();   //Get.find<AuthService>();
  final emailTextController = TextEditingController();
  final passwordTextController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isPasswordVisible = false;

  final FocusNode emailFocusNode = FocusNode(); // Add a FocusNode
  bool isEmailFocused = false;

  final FocusNode passwordFocusNode = FocusNode(); // Add a FocusNode
  bool isPasswordFocused = false;
 

  @override
  void initState(){
    super.initState();
    emailFocusNode
        .addListener(_onEmailFocusChange);
    passwordFocusNode
        .addListener(_onPasswordFocusChange);
  }

  @override
  void dispose() {
    emailFocusNode.removeListener(
        _onEmailFocusChange);
    passwordFocusNode.removeListener(
        _onPasswordFocusChange); // Remove listener to avoid memory leaks
    super.dispose();
  }

  void _onEmailFocusChange() {
    setState(() {
      isEmailFocused = emailFocusNode.hasFocus;
    });
  }

  void _onPasswordFocusChange() {
    setState(() {
      isPasswordFocused = passwordFocusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 80.w, left: 20.w, bottom: 10.h),
                    child: Text(
                      "Welcome",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 25.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Glad to have you back, please enter your login details.",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 15.sp,
                        fontWeight: FontWeight.normal,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(height: 50.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Email",
                      style: TextStyle(
                         fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.normal,
                      )
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          if (isEmailFocused)
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 5,
                              offset: Offset(0, 3),
                            ),
                        ],
                        color: Colors.white,
                      ),
                      child:TextFormField(
                        focusNode:
                            emailFocusNode,
                      controller: emailTextController,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color:
                                    const Color.fromARGB(255, 219, 219, 220)),
                          ),
                          hintText: 'Enter your email',
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 10.0),
                        ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                  ),
                  ),
                  SizedBox(height: 30.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Password",
                      style: TextStyle(
                         fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.normal,
                      )
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          if (isPasswordFocused)
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 5,
                              offset: Offset(0, 3),
                            ),
                        ],
                        color: Colors.white,
                      ),
                      child:TextFormField(
                        focusNode:
                            passwordFocusNode,
                      controller: passwordTextController,
                      obscureText: !_isPasswordVisible,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color:
                                    const Color.fromARGB(255, 219, 219, 220)),
                          ),
                        //border: OutlineInputBorder(),
                        hintText: 'Enter your password',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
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
                        return null;
                      },
                    ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 2.h, right: 10.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Get.toNamed('/forgot_password');
                          },
                          child: const Text(
                            'Forgot Password?',
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              fontWeight: FontWeight.normal,
                              color: Color(0XFF4E4B66),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 80),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Obx(() => ElevatedButton(
                      onPressed: (authController.loadingState.value) ? null : () {
                        // Call the function to handle login
                         ///Get.toNamed('/dashboard');
                        if (_formKey.currentState?.validate() ?? false) {
                          Get.find<AuthController>().login(emailTextController.text, passwordTextController.text);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: (authController.state.value is LoginLoadingState) ? AppColors.ash : Color(0XFF446BD0),
                        foregroundColor: Color.fromARGB(255, 239, 238, 238),
                        minimumSize: Size(400.w, 60.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        textStyle: TextStyle(fontSize: 20.sp),
                      ),
                      child:  (authController.loadingState.value) ? CircularProgressIndicator() : 
                      Text(
                        "Login",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, //Color(0XFFF28E48),
                        ),
                      )
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            "Don't have an account?",
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              fontWeight: FontWeight.normal,
                              color: AppColors.ash,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {

                            Get.toNamed('/register_email');
                          },
                          child: Text(
                            "Register",
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              color: Colors.blue,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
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
