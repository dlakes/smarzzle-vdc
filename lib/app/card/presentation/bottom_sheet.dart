import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void successBottomSheet(BuildContext context) {
  Get.bottomSheet(
      elevation: 0,
      useRootNavigator: true,
      barrierColor: AppColors.primaryColor.withOpacity(0.5),
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: true,
      backgroundColor: const Color.fromARGB(255, 248, 249, 251),
      shape: const RoundedRectangleBorder(
          //borderRadius: BorderRadius.circular(30),
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30), topRight: Radius.circular(30))),
      Container(
          // elevation: 2.0,
          // borderRadius: BorderRadius.circular(15),
          child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
              child: SingleChildScrollView(
                child: Column(children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0, top: 10.0),
                    child: Row(
                      children: [
                        Text("Fund Card",
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              color: AppColors.primaryColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            )),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              onPressed: () {
                                Get.back();
                              },
                              icon: Image.asset('assets/x-circle.png'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(color: AppColors.primaryColor),
                  Center(
                    child: Column(children: [
                      Image.asset(
                        'assets/success.png',
                        fit: BoxFit.cover,
                        //width: 1000.0
                        width: 250,
                        height: 280,
                      ),
                      Text("Transaction Successful",
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            color: AppColors.primaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          )),
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0, bottom: 80.0),
                        child: Text(
                          "You have successfully funded your card\nwith \$1,000 your new card\nbalance is \$2,500.",
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            //color: AppColors.primaryColor,
                            //fontSize: 16,
                            //fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ]),
                  )
                ]),
              ))));
}

void fundBottomSheet(BuildContext context) {
  Get.bottomSheet(
    useRootNavigator: true,
    barrierColor: AppColors.primaryColor.withOpacity(0.5),
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: true,
    backgroundColor: const Color.fromARGB(255, 248, 249, 251),
    shape: const RoundedRectangleBorder(
        //borderRadius: BorderRadius.circular(30),
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30), topRight: Radius.circular(30))),
    Container(
        child: SingleChildScrollView(
      child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10.0),
              child: Row(
                children: [
                  Text(
                    "Fund Card",
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      color: AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: Image.asset('assets/x-circle.png'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(color: AppColors.primaryColor),
            Form(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  const Padding(
                    padding: EdgeInsets.only(
                      left: 20.0,
                      top: 10.0,
                    ),
                    child: Text('Amount to fund in Dollars',
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20.0, top: 3.0, right: 20.0),
                    child: TextFormField(
                      //controller: emailTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '100,000.00',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter your email';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(
                      left: 20.0,
                      top: 20.0,
                    ),
                    child: Text('Current Rate',
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20.0, bottom: 10.0, right: 20.0),
                    child: TextFormField(
                      //controller: emailTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '100,000.00',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter your email';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 20.0, top: 10.0),
                    child: Text('Naira equivalent',
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20.0, bottom: 90.0, right: 20.0),
                    child: TextFormField(
                      //controller: emailTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '100,000.00',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter your email';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: ElevatedButton(
                        onPressed: () {
                          Get.back();
                          successBottomSheet(context);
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
                        child: Text(
                          "Fund Card",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white, //Color(0XFFF28E48),
                          ),
                        )),
                  ),
                  Text("")
                ]))
          ])),
    )),
  );
}

void createCardBottomSheet(BuildContext context) {
  Get.bottomSheet(
      useRootNavigator: true,
      barrierColor: AppColors.primaryColor.withOpacity(0.5),
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: true,
      backgroundColor: const Color.fromARGB(255, 248, 249, 251),
      shape: const RoundedRectangleBorder(
          //borderRadius: BorderRadius.circular(30),
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30), topRight: Radius.circular(30))),
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Container(
          child: SingleChildScrollView(
              child: Column(children: [
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10.0),
              child: Row(
                children: [
                  Text(
                    "Create Card",
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      color: AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: Image.asset('assets/x-circle.png'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(color: AppColors.primaryColor),
            Form(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  const Padding(
                    padding: EdgeInsets.only(
                      left: 20.0,
                      top: 10.0,
                    ),
                    child: Text('Card Name',
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20.0, top: 3.0, right: 20.0),
                    child: TextFormField(
                      //controller: emailTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'My primary card',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter your email';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(
                      left: 20.0,
                      top: 15.0,
                    ),
                    child: Text('Amount to fund (\$)',
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20.0, bottom: 10.0, right: 20.0),
                    child: TextFormField(
                      //controller: emailTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '100,000.00',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter your email';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 20.0, top: 8.0),
                    child: Text('Applicable Charges (\$)',
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20.0, bottom: 10.0, right: 20.0),
                    child: TextFormField(
                      //controller: emailTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '100,000.00',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter your email';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),

                  const Padding(
                    padding: EdgeInsets.only(left: 20.0, top: 8.0),
                    child: Text('Total Payable (\$)',
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          color: AppColors.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20.0, bottom: 60.0, right: 20.0),
                    child: TextFormField(
                      //controller: emailTextController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: '100,000.00',
                        contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter your email';
                      //   }
                      //   return null;
                      // },
                    ),
                  ),

                  //
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: ElevatedButton(
                        onPressed: () {
                          //Get.back();
                          //successBottomSheet(context);
                          Get.toNamed('/card_starter');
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
                        child: Text(
                          "Proceed",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white, //Color(0XFFF28E48),
                          ),
                        )),
                  ),
                  Text("")
                ]))
          ])),
        ),
      ));
}

void freezeAccountBottomSheet(BuildContext context) {
  Get.bottomSheet(
    useRootNavigator: true,
    barrierColor: AppColors.primaryColor.withOpacity(0.5),
    isScrollControlled: true,
    isDismissible: true,
    enableDrag: true,
    backgroundColor: const Color.fromARGB(255, 248, 249, 251),
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30), topRight: Radius.circular(30))),
    Container(
        child: SingleChildScrollView(
      child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Column(children: [
            SizedBox(height: 35.0),
            Text(
              "Delete Account",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontFamily: 'DmSans',
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 20.0),
            Padding(
                padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                child: Text(
                  "Are you sure you want to delete your account.\n Deleting your account will clear all your data",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'DmSans',
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                )),
            SizedBox(height: 30.0),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Get.back();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFFB20610),
                        foregroundColor: Colors.white,
                        minimumSize: Size(140.w, 60.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              10.0), // Adjust the radius as needed
                        ),
                        //side: BorderSide(color: Color(0XFF446BD0), width: 2),
                        //textStyle: const TextStyle(fontSize: 20),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // SizedBox(width: 15.w),

                    ElevatedButton(
                      onPressed: () {
                        Get.back();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Color(0XFF446BD0),
                        minimumSize: Size(140.w, 60.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              10.0), // Adjust the radius as needed
                        ),
                        side: BorderSide(color: Color(0XFF446BD0), width: 2),
                        //textStyle: TextStyle(fontSize: 20.sp),
                      ),
                      child: Text(
                        "Proceed",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ]),
            ),
            SizedBox(height: 30.0)
          ])),
    )),
  );
}

void completeKYCBottomSheet(BuildContext context) {
  Get.bottomSheet(
    useRootNavigator: true,
    barrierColor: AppColors.primaryColor.withOpacity(0.5),
    isScrollControlled: true,
    isDismissible: true,
    enableDrag: true,
    backgroundColor: const Color.fromARGB(255, 248, 249, 251),
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30), topRight: Radius.circular(30))),
    Container(
        child: SingleChildScrollView(
      child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Column(children: [
            SizedBox(height: 35.0),
            Text(
              "Complete KYC Setup",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontFamily: 'DmSans',
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 20.0),
            Padding(
                padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                child: Text(
                  "You need to complete your KYC before you \n can  access this feature.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'DmSans',
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                )),
            SizedBox(height: 30.0),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Get.back();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFFB20610),
                        foregroundColor: Colors.white,
                        minimumSize: Size(140.w, 60.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              10.0), // Adjust the radius as needed
                        ),
                        //side: BorderSide(color: Color(0XFF446BD0), width: 2),
                        //textStyle: const TextStyle(fontSize: 20),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // SizedBox(width: 15.w),

                    ElevatedButton(
                      onPressed: () {
                        Get.back();
                        Get.toNamed('/kyc_starter');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Color(0XFF446BD0),
                        minimumSize: Size(140.w, 60.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              10.0), // Adjust the radius as needed
                        ),
                        side: BorderSide(color: Color(0XFF446BD0), width: 2),
                        //textStyle: TextStyle(fontSize: 20.sp),
                      ),
                      child: Text(
                        "Proceed",
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ]),
            ),
            SizedBox(height: 30.0)
          ])),
    )),
  );
}
