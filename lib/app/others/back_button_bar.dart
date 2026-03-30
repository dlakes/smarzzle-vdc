import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BackButtonBar extends StatelessWidget {
  final title;

  BackButtonBar({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: GestureDetector(
          onTap: () {
            // Handle the click action for the icon here
            Get.back();
          },
          child: SvgPicture.asset('assets/back.svg'),
        ),
      ),

      //SizedBox(width: 6.w), // Adjust the width as needed for spacing

      Expanded(
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ),
      ),

      Visibility.maintain(
        visible: false,
        child: Expanded(
          child: Center(
            child: Text(
              "test",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}
