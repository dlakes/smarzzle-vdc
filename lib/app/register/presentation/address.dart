import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/register/domain/controller/register_controller.dart';
import 'package:smarzzle_app/core/constant/colors.dart';

class RegisterAddress extends StatefulWidget {
  @override
  _RegisterAddressState createState() => _RegisterAddressState();
}

class _RegisterAddressState extends State<RegisterAddress> {
  final TextEditingController countryTextController = TextEditingController();
  final TextEditingController addressTextController = TextEditingController();
  final TextEditingController postalCodeTextController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final RegisterController registerController = Get.put(RegisterController());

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
    double deviceDataAsDouble = deviceData.toDouble();

    return Scaffold(
      resizeToAvoidBottomInset: false, // Prevent resizing when keyboard appears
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
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Register a free account and start your \nVirtual Dollar card journey with us.",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text("Country",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
                  ),

                  Obx(
                    () => 
                    Padding(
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
                          border: Border.all(width: 1.0, color: AppColors.ash),
                          //color: Colors.white,
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: registerController.countryList.contains(
                                    registerController.selectedCountry.value)
                                ? registerController.selectedCountry.value
                                : null,
                            icon:
                                SvgPicture.asset('assets/countryDropDown.svg'),
                            hint: Text(
                              "Select your Country",
                              style: TextStyle(
                                fontFamily: 'Raleway',
                                color: Color(0XFF989797),
                                fontSize: 15,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            isDense: true,
                            items: registerController.countryList
                                .map(buildMenuItem)
                                .toList(),
                            onChanged: (newValue) {
                              if (newValue != null) {
                                registerController.setSelectedCountry(newValue);
                              }
                            },
                            onTap: () {},
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text("Address / Street name",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextFormField(
                      controller: addressTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '',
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
                          return 'Enter your address';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 10),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "State ",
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
                          border: Border.all(width: 1.0, color: AppColors.ash),
                          //color: Colors.white,
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: registerController.nigeriaStates.contains(
                                    registerController.selectedStates.value)
                                ? registerController.selectedStates.value
                                : null,
                            icon:
                                SvgPicture.asset('assets/countryDropDown.svg'),
                            hint: Text(
                              "Select your State",
                              style: TextStyle(
                                fontFamily: 'Raleway',
                                color: Color(0XFF989797),
                                fontSize: 15,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            isDense: true,
                            items: registerController.nigeriaStates
                                .map(buildMenuItem)
                                .toList(),
                            onChanged: (newValue) {
                              if (newValue != null) {
                                registerController.setSelectedStates(newValue);
                              }
                            },
                            onTap: () {},
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  //SizedBox(height: deviceDataAsDouble),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Postal Code",
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        color: AppColors.textColor,
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextFormField(
                      controller: postalCodeTextController,
                       keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.ash),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primaryColor),
                        ),
                        // suffixIcon: GestureDetector(
                        //   onTap: () {
                        //     // Handle calendar icon tap event here
                        //   },
                        //   child: Icon(
                        //     Icons.calendar_today,
                        //     color:
                        //         AppColors.ash, // Customize icon color if needed
                        //   ),
                        // ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your postal code';
                        }
                        return null;
                      },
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
                          registerController.navigateToUserName(
                            Get.arguments['email'],
                            Get.arguments['otp'],
                            Get.arguments['firstname'],
                            Get.arguments['lastname'],
                            Get.arguments['password'],
                            Get.arguments['dob'],
                            addressTextController.text,
                            //stateTextController.text,
                            postalCodeTextController.text,
                          );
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
                        "Proceed",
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
      ),
    );
  }
}
