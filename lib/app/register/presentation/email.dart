import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:smarzzle_app/app/register/domain/controller/register_controller.dart';

class RegisterEmail extends StatefulWidget {
  @override
  _RegisterEmailState createState() => _RegisterEmailState();
}

class _RegisterEmailState extends State<RegisterEmail> {
  final TextEditingController emailTextController = TextEditingController();
  final TextEditingController passwordTextController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isEmailFocused = false;
  final FocusNode emailFocusNode = FocusNode();
  final RegisterController registerController = Get.put(RegisterController());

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
                      "Register Your Account",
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
                      "Register a free account and start your\nVirtual Dollar card journey with us.",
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
                    child: Text("Email",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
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
                      child: TextFormField(
                        controller: emailTextController,
                        focusNode:
                            emailFocusNode, // Assign the FocusNode to the TextFormField
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color:
                                    const Color.fromARGB(255, 219, 219, 220)),
                          ),
                          hintText: '',
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 10.0),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          // Regular expression for validating email addresses
                          // This regex is a basic one, you can modify it to fit your requirements
                          // final emailRegExp =
                          //     RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                          // if (!emailRegExp.hasMatch(value)) {
                          //   return 'Please enter a valid email address';
                          // }
                          return null;
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 110),
                  Obx(() => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: ElevatedButton(
                          onPressed: (registerController.loadingState.value)
                              ? null
                              : () {
                                  // Call the function to handle login
                                  if (_formKey.currentState?.validate() ??
                                      false) {
                                    //ApiService.handleLogin(emailTextController.text, passwordTextController.text);
                                    registerController
                                        .postEmail(emailTextController.text);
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
