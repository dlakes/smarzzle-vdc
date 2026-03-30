import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:smarzzle_app/app/others/back_button_bar.dart';
import 'package:smarzzle_app/app/settings/presentation/transaction_pin.dart';
import 'package:smarzzle_app/app/settings/presentation/update_password.dart';
import 'package:smarzzle_app/app/card/presentation/bottom_sheet.dart';

class SecuritySetting extends StatefulWidget {
  @override
  _SecuritySettingState createState() => _SecuritySettingState();
}

class _SecuritySettingState extends State<SecuritySetting> {
  bool isSwitchedBiometrics = true;
  bool isSwitchedAuth = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //resizeToAvoidBottomInset: false, // Prevent resizing when keyboard appears
      body: ListView(
        children: [
          DashboardBar(),
          BackButtonBar(title: 'Security Settings'),
          SizedBox(height: 50.0),
          Container(
            width: 180.0,
            height: 70.0,
            color: Color(0XFFFCFCFC),
            child: Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: Column(
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Password",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontFamily: 'DMSans',
                              fontSize: 18,
                            ),
                          ),
                          TextButton(
                              onPressed: () {
                                Get.to(() => UpdatePassword());
                              },
                              child: Text(
                                "Change Password",
                                style: TextStyle(
                                  fontFamily: 'DMSans',
                                  color: AppColors.primaryColor,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.normal,
                                ),
                              ))
                        ]),
                    Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                      Text(
                        "Change your password",
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Color(0XFFBBBBBB),
                          fontFamily: 'DMSans',
                          fontSize: 12,
                        ),
                      ),
                    ]),
                  ],
                )),
          ),
          Container(
            width: 180.0,
            height: 70.0,
            color: Color(0XFFFCFCFC),
            child: Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: Column(
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Manage Transaction PIN",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontFamily: 'DMSans',
                              fontSize: 18,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                               Get.to(() => TransactionPin());
                            },
                            child: Text(
                              "Manage PIN",
                              style: TextStyle(
                                fontFamily: 'DMSans',
                                color: AppColors.primaryColor,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ]),
                    Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                      Text(
                        "Manage your 4-digit transaction PIN",
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Color(0XFFBBBBBB),
                          fontFamily: 'DMSans',
                          fontSize: 12,
                        ),
                      ),
                    ]),
                  ],
                )),
          ),
          Container(
            width: 180.0,
            height: 70.0,
            color: Color(0XFFFCFCFC),
            child: Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Turn on Biometrics\n',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontFamily: 'DMSans',
                                fontSize: 18,
                              ),
                            ),
                            TextSpan(
                              text: "Login with your Face ID or fingerlog.d.",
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

                      //Use Flutter Switch
                      Switch(
                        value: isSwitchedBiometrics,
                        activeColor: Colors.white,
                        activeTrackColor: AppColors.primaryColor,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: Color(0XFFBBBBBB),
                        onChanged: (value) {
                          setState(() {
                            isSwitchedBiometrics = value;
                          });
                        },
                      )
                    ])),
          ),
          Container(
            width: 180.0,
            height: 70.0,
            color: Color(0XFFFCFCFC),
            child: Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Two-Factor Authentication\n\n',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontFamily: 'DMSans',
                                fontSize: 18,
                              ),
                            ),
                            TextSpan(
                              text:
                                  "Protect your funds",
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

                      //Use Flutter Switch
                      Switch(
                        value: isSwitchedAuth,
                        activeColor: Colors.white,
                        activeTrackColor: AppColors.primaryColor,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: Color(0XFFBBBBBB),
                        onChanged: (value) {
                          setState(() {
                            isSwitchedAuth = value;
                          });
                        },
                      )
                    ])),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                   freezeAccountBottomSheet(context);
                },
                child: const Text(
                  "Delete Account",
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontWeight: FontWeight.w500,
                    color: Color(0XFFB20610),
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
