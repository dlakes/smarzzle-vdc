import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/dashboard/domain/controller/dashboard_controller.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:smarzzle_app/app/others/back_button_bar.dart';
import 'package:smarzzle_app/app/settings/presentation/components/roundimage_container.dart';

class PersonalInfo extends StatefulWidget {
  @override
  _PersonalInfoState createState() => _PersonalInfoState();
}

class _PersonalInfoState extends State<PersonalInfo> {

  final DashboardController dashboardController = DashboardController.instance;
  final TextEditingController firstname = TextEditingController();
  final TextEditingController lastname = TextEditingController();
    final TextEditingController dob = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isPasswordVisible = false;
  bool isCheckedTop = false;
  bool isCheckedBottom = false;


  @override
  void initState() {
    super.initState();
    dashboardController.dashboard();
    firstname.text = dashboardController.userIndex.user?.firstname ?? '';
    lastname.text = dashboardController.userIndex.user?.lastname ?? '';
    dob.text = dashboardController.userIndex.user?.lastname ?? '';
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      resizeToAvoidBottomInset: false, // Prevent resizing when keyboard appears
      body: ListView(
        children: [
          DashboardBar(),
          BackButtonBar(title: 'Personal Information'),
          SizedBox(height: 15.0),

          RoundImageContainer(imageUrl: "https://pixabay.com/get/ge7b5fdc45dc4bd33e24a96b40edb7b24ba064e3f58722a1f7670c202e6baf926d73cdd6d3335bfba75257864a17719993ac079d429b9e804fc7014c4257f789e463eda130ce4be011c2bf66cc11cc967_640.png"),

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
                        controller:firstname,
                        readOnly: true, 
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
                        controller: lastname,
                        readOnly: true, 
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

                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 20.0),
                    //   child: Text(
                    //     "Password",
                    //     style: TextStyle(
                    //       fontFamily: 'DMSans',
                    //       color: AppColors.textColor,
                    //       fontSize: 16.sp,
                    //       fontWeight: FontWeight.normal,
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
                    //       enabledBorder: OutlineInputBorder(
                    //         borderSide: BorderSide(color: AppColors.ash),
                    //       ),
                    //       focusedBorder: OutlineInputBorder(
                    //         borderSide:
                    //             BorderSide(color: AppColors.primaryColor),
                    //       ),
                    //       suffixIcon: IconButton(
                    //         icon: Icon(
                    //           _isPasswordVisible
                    //               ? Icons.visibility
                    //               : Icons.visibility_off,
                    //         ),
                    //         color: AppColors.ash,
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
                        controller: dob,
                        readOnly: true, 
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
                          suffixIcon: GestureDetector(
                            onTap: () {
                              // Handle calendar icon tap event here
                            },
                            child: Icon(
                              Icons.calendar_today,
                              color: AppColors
                                  .ash, // Customize icon color if needed
                            ),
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

                    SizedBox(height: 100.h),

              
               

                    //Expanded(
                    Visibility(
                      visible: false,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: ElevatedButton(
                          onPressed: () {
                            // Call the function to handle login
                            // if (_formKey.currentState?.validate() ?? false) {
                            //   //ApiService.handleLogin(emailTextController.text,
                            //   //   passwordTextController.text);
                            // }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0XFF446BD0),
                            foregroundColor: Color.fromARGB(255, 239, 238, 238),
                            minimumSize: Size(356, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            textStyle: TextStyle(fontSize: 18.sp),
                          ),
                          child: Text(
                            "Update",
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
