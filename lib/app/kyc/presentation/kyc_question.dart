import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/kyc/domain/controller/kyc_controller.dart';
import 'package:smarzzle_app/app/register/domain/controller/register_controller.dart';
import 'package:smarzzle_app/core/constant/colors.dart';

class KycQuestion extends StatefulWidget {
  @override
  _KycQuestionState createState() => _KycQuestionState();
}

class _KycQuestionState extends State<KycQuestion> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final KycController kycController = Get.put(KycController());

  DropdownMenuItem<String> buildMenuItem(String item) => DropdownMenuItem(
        value: item,
        child: Text(
          item,
          style: TextStyle(
            fontFamily: 'Raleway',
            color: Color(0XFF424040),
            fontSize: 14,
            fontWeight: FontWeight.normal,
          ),
        ),
      );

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
                  'assets/step1.svg',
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
                          "Complete your KYC",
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
                            "Do you identify as a politically exposed person?",
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              color: AppColors.textColor,
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                            )),
                      ),

                      Obx(
                        () => Padding(
                          padding: const EdgeInsets.only(
                              left: 20.0, bottom: 10.0, right: 20.0, top: 3.0),
                          child: Container(
                            width: Get.width,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            //
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border:
                                  Border.all(width: 1.0, color: AppColors.ash),
                              //color: Colors.white,
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: kycController.optionList.contains(
                                        kycController.selectedOption.value)
                                    ? kycController.selectedOption.value
                                    : null,
                                icon: SvgPicture.asset(
                                    'assets/countryDropDown.svg'),
                                hint: Text(
                                  "-- Select --",
                                  style: TextStyle(
                                    fontFamily: 'Raleway',
                                    color: Color(0XFF989797),
                                    fontSize: 15,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                isDense: true,
                                items: kycController.optionList
                                    .map(buildMenuItem)
                                    .toList(),
                                onChanged: (newValue) {
                                  if (newValue != null) {
                                    kycController.setSelectedOption(newValue);
                                  }
                                },
                                onTap: () {},
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                          "Are you a family member and/or a close\nassociate of a politically exposed person?",
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            color: AppColors.textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),

                      Obx(
                        () => Padding(
                          padding: const EdgeInsets.only(
                              left: 20.0, bottom: 10.0, right: 20.0, top: 3.0),
                          child: Container(
                            width: Get.width,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            //
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border:
                                  Border.all(width: 1.0, color: AppColors.ash),
                              //color: Colors.white,
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: kycController.optionList.contains(
                                        kycController.selectedOption2.value)
                                    ? kycController.selectedOption2.value
                                    : null,
                                icon: SvgPicture.asset(
                                    'assets/countryDropDown.svg'),
                                hint: Text(
                                  "--Select--",
                                  style: TextStyle(
                                    fontFamily: 'Raleway',
                                    color: Color(0XFF989797),
                                    fontSize: 15,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                isDense: true,
                                items: kycController.optionList
                                    .map(buildMenuItem)
                                    .toList(),
                                onChanged: (newValue) {
                                  if (newValue != null) {
                                    kycController.setSelectedOption2(newValue);
                                  }
                                },
                                onTap: () {},
                              ),
                            ),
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
                            if (_formKey.currentState?.validate() ?? false) {
                              if (kycController.selectedOption.value == '') {
                                Get.snackbar(
                                  'Error',
                                  'All fields are required',
                                  backgroundColor: Color(0XFFB20610),
                                  colorText: Colors.white,
                                  //snackPosition: SnackPosition.BOTTOM
                                );
                              } else if (kycController.selectedOption2.value ==
                                  '') {
                                Get.snackbar(
                                  'Error',
                                  'All fields are required',
                                  backgroundColor: Color(0XFFB20610),
                                  colorText: Colors.white,
                                  //snackPosition: SnackPosition.BOTTOM
                                );
                              } else {
                                Get.toNamed('/bvn_screen', arguments: {});
                              }
                            }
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
                            "Continue",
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
