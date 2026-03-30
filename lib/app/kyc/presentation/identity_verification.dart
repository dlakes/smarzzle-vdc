import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/kyc/domain/controller/kyc_controller.dart';
import 'package:smarzzle_app/app/register/domain/controller/register_controller.dart';
import 'package:smarzzle_app/core/constant/colors.dart';

class IdentityVerification extends StatefulWidget {
  @override
  _IdentityVerificationState createState() => _IdentityVerificationState();
}

class _IdentityVerificationState extends State<IdentityVerification> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final KycController kycController = Get.put(KycController());

  @override
  Widget build(BuildContext context) {
    var deviceData = (MediaQuery.of(context).size.height / 4) - 100;
    var centerWidth = ((MediaQuery.of(context).size.width) / 5) - 5;
    double deviceDataAsDouble = deviceData.toDouble() + 10;

    return Scaffold(
      resizeToAvoidBottomInset: false, // Prevent resizing when keyboard appears
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Row(children: [
                IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: SvgPicture.asset(
                    'assets/arrow-left.svg',
                    // width: 14,
                    // height: 14
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: const Text(
                    "Back",
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      color: AppColors.primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: centerWidth),
                SvgPicture.asset(
                  'assets/step3.svg',
                )
              ]),
            ),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding:
                            EdgeInsets.only(top: 20, left: 20.0, bottom: 20.0),
                        child: Text(
                          "One more step",
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      // const Padding(
                      //   padding: EdgeInsets.symmetric(horizontal: 20.0),
                      //   child: Text(
                      //     "Register a free account and start your \nVirtual Dollar card journey with us.",
                      //     textAlign: TextAlign.left,
                      //     style: TextStyle(
                      //       fontSize: 15,
                      //       color: Colors.black,
                      //     ),
                      //   ),
                      // ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                            "Before you can make any transaction on Smarzzle, we are required by law to verify your identity.",
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              color: AppColors.textColor,
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                            )),
                      ),

                      const SizedBox(height: 20),

                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                            "To do this, you’ll have to upload a valid government-issued ID like an;",
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              color: AppColors.textColor,
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                            )),
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text.rich(
                          TextSpan(
                            style: TextStyle(fontSize: 10.0, color: Colors.black),
                            children: [
                              TextSpan(
                                text: 'International Passport\n',
                                style: TextStyle(
                                  fontWeight: FontWeight.normal,
                                  color: AppColors.primaryColor,
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                ),
                              ),
                              TextSpan(
                                text: 'Driver\'s License \n',
                                style: TextStyle(
                                  fontWeight: FontWeight.normal,
                                  color: AppColors.primaryColor,
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                ),
                              ),
                              TextSpan(
                                text: 'National ID',
                                style: TextStyle(
                                  fontWeight: FontWeight.normal,
                                  color: AppColors.primaryColor,
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: deviceDataAsDouble),

                      //Expanded(
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: ElevatedButton(
                          onPressed: () {
                            // Call the function to handle login
                            kycController.finalizeKYC();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0XFF446BD0),
                            foregroundColor: Color.fromARGB(255, 239, 238, 238),
                            minimumSize: Size(400, 55),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            textStyle: const TextStyle(fontSize: 20),
                          ),
                          child: const Text(
                            "Finalise",
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              //color: Colors.blue,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
