import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:smarzzle_app/app/register/domain/controller/register_controller.dart';


class RegisterUsername extends StatefulWidget {
  @override
  _RegisterUsernameState createState() => _RegisterUsernameState();
}

class _RegisterUsernameState extends State<RegisterUsername> {
  final RegisterController registerController = Get.put(RegisterController());

  final TextEditingController tagController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode(); // Add a FocusNode

  bool isEmailFocused = false;

  @override
  void initState() {
    super.initState();
    emailFocusNode
        .addListener(_onEmailFocusChange); // Add listener to the FocusNode
  }

  @override
  void dispose() {
    emailFocusNode.removeListener(
        _onEmailFocusChange); // Remove listener to avoid memory leaks
    super.dispose();
  }

  void _onEmailFocusChange() {
    setState(() {
      isEmailFocused = emailFocusNode.hasFocus;
    });
  }

  //final TextEditingController emailTextController = TextEditingController();
  //final TextEditingController passwordTextController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    var deviceData = (MediaQuery.of(context).size.height / 4) - 100;
    double deviceDataAsDouble = deviceData.toDouble();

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
                    child: Text("Tag/username",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
                  ),

                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  //   child: TextFormField(
                  //     controller: emailTextController,
                  //     decoration: InputDecoration(
                  //       border: OutlineInputBorder(),
                  //       hintText: '',
                  //       contentPadding: EdgeInsets.symmetric(vertical: 10.0),
                  //     ),
                  //     validator: (value) {
                  //       if (value == null || value.isEmpty) {
                  //         return 'Please enter your email';
                  //       }
                  //       return null;
                  //     },
                  //   ),
                  // ),

                  const SizedBox(height: 30),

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
                        controller: tagController,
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
                            return 'Please enter preferred username';
                          }
                          return null;
                        },
                      ),
                    ),
                  ),

                  // const SizedBox(height: 80),

                  SizedBox(height: deviceDataAsDouble),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: ElevatedButton(
                      onPressed: () {
                        // Call the function to handle login
                        if (_formKey.currentState?.validate() ?? false) {

                          registerController.postTag(Get.arguments, tagController.text);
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
