import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/auth/domain/controller/auth_controller.dart';
import 'package:smarzzle_app/core/constant/colors.dart';


class ForgotPassword extends StatefulWidget {
  @override
  _ForgotPasswordState createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController emailTextController = TextEditingController();
  final TextEditingController passwordTextController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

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
                  const Padding(
                    padding: EdgeInsets.only(top: 80, left: 20.0, bottom: 10.0),
                    child: Text(
                      "Forgot Password",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Please enter the email address you registered \non Smarzzle with, to receive an OTP for \npassword reset",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Email",
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        fontWeight: FontWeight.normal,
                        fontSize: 16,
                        color: Color.fromARGB(255, 76, 75, 75),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextFormField(
                      controller: emailTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 30),
                  // const Padding(
                  //   padding: EdgeInsets.symmetric(horizontal: 20.0),
                  //   child: Text(
                  //     "Password",
                  //     style: TextStyle(
                  //       fontFamily: 'DMSans',
                  //       fontWeight: FontWeight.normal,
                  //       fontSize: 16,
                  //       color: Color.fromARGB(255, 76, 75, 75),
                  //     ),
                  //   ),
                  // ),
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  //   child: TextFormField(
                  //     controller: passwordTextController,
                  //     obscureText: !_isPasswordVisible,
                  //     decoration: InputDecoration(
                  //       border: OutlineInputBorder(),
                  //       hintText: '',
                  //       contentPadding: EdgeInsets.symmetric(vertical: 10.0),
                  //       suffixIcon: IconButton(
                  //         icon: Icon(
                  //           _isPasswordVisible
                  //               ? Icons.visibility
                  //               : Icons.visibility_off,
                  //         ),
                  //         onPressed: () {
                  //           setState(() {
                  //             _isPasswordVisible = !_isPasswordVisible;
                  //           });
                  //         },
                  //       ),
                  //     ),
                  //     validator: (value) {
                  //       if (value == null || value.isEmpty) {
                  //         return 'Please enter your password';
                  //       }
                  //       return null;
                  //     },
                  //   ),
                  // ),
                  // Padding(
                  //   padding: const EdgeInsets.only(top: 2.0, right: 10.0),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.end,
                  //     children: [
                  //       TextButton(
                  //         onPressed: () {
                  //           // Placeholder for Forgot Password functionality
                  //         },
                  //         child: const Text(
                  //           'Forgot Password?',
                  //           style: TextStyle(
                  //             fontFamily: 'DMSans',
                  //             fontWeight: FontWeight.normal,
                  //             color: Color(0XFF4E4B66),
                  //           ),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  const SizedBox(height: 80),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: ElevatedButton(
                      onPressed: () {
                        // Call the function to handle login
                        // if (_formKey.currentState?.validate() ?? false) {
                        //   //ApiService.handleLogin(emailTextController.text, passwordTextController.text);
                        // }
                        //Get.toNamed('/create_password');
                        Get.find<AuthController>().resetPassword(emailTextController.text);

                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFF446BD0),
                        foregroundColor: Color.fromARGB(255, 239, 238, 238),
                        minimumSize: Size(400, 60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        textStyle: const TextStyle(fontSize: 20),
                      ),
                      child: const Text(
                        "Send Code",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, //Color(0XFFF28E48),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            "Already have an account?",
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              fontWeight: FontWeight.normal,
                              color: AppColors.ash,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Get.toNamed('/login');
                          },
                          child: const Text(
                            "Login",
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              color: Colors.blue,
                              fontSize: 15,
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
