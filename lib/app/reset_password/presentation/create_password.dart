import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/auth/domain/controller/auth_controller.dart';
import 'package:smarzzle_app/core/constant/colors.dart';


class CreatePassword extends StatefulWidget {
  @override
  _CreatePasswordState createState() => _CreatePasswordState();
}

class _CreatePasswordState extends State<CreatePassword> {
  final TextEditingController otpController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isPasswordVisible1 = false;
  bool _isPasswordVisible2 = false;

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
                      "Create new password",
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
                      "If an account exists for wumzee97@gmail.com,\na password reset link will arrive your inbox \nshortly",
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
                      "OTP",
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
                      controller: otpController,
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

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "New Password",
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
                      controller: passwordController,
                      obscureText: !_isPasswordVisible1,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordVisible1
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              _isPasswordVisible1 = !_isPasswordVisible1;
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

                  const SizedBox(height: 30),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Confirm Password",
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
                      controller: confirmController,
                      obscureText: !_isPasswordVisible2,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordVisible2
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              _isPasswordVisible2 = !_isPasswordVisible2;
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

                  const SizedBox(height: 80),
                  
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: ElevatedButton(
                      onPressed: () {
                        // Call the function to handle login
                        if (_formKey.currentState?.validate() ?? false) {
                          //ApiService.handleLogin(emailTextController.text, passwordTextController.text);
                          Get.find<AuthController>().createPassword(otpController.text, passwordController.text);
                        }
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
                        "Create Password",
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
                            "Remember password?",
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
