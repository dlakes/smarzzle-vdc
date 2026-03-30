import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:smarzzle_app/app/others/back_button_bar.dart';

class CardStarter extends StatefulWidget {
  @override
  _CardStarterState createState() => _CardStarterState();
}

class _CardStarterState extends State<CardStarter> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        body: ListView(children: [
      DashboardBar(),
    
      BackButtonBar(title: 'Create Card'),

      SizedBox(height: 116.h),

      SvgPicture.asset('assets/illustrationCard.svg'),

      Padding(
        padding: const EdgeInsets.all(20.0),
        child: Text(
          "Your card creation request has been\n submitted successfully. We will notify you\n as soon as your card is ready",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 14,
            //fontWeight: FontWeight.bold,
            //color: Colors.blue,
          ),
        ),
      ),

      SizedBox(height: 140.h),
      Padding(
        padding: const EdgeInsets.all(20.0),
        child: ElevatedButton(
            onPressed: () {
              // Call the function to handle login
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0XFF446BD0),
              foregroundColor: Color.fromARGB(255, 239, 238, 238),
              minimumSize: Size(400, 60),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              textStyle: TextStyle(fontSize: 20.sp),
            ),
            child: Text(
              "Done",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white, //Color(0XFFF28E48),
              ),
            )),
      ),
    ]));
  }
}
