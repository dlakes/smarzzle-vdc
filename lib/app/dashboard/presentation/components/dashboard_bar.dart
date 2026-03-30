import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/dashboard/domain/controller/dashboard_controller.dart';
import 'package:smarzzle_app/app/settings/presentation/personal_info.dart';

class DashboardBar extends StatefulWidget {
  @override
  _DashboardBarState createState() => _DashboardBarState();
}

class _DashboardBarState extends State<DashboardBar> {
  final DashboardController dashboardController =
      Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(
        child: Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            onPressed: () {},
            icon: Image.asset('assets/bellDark.png'),
            iconSize: 100,
          ),
        ),
      ),
      Text(
        'Smarzzle',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 25,
          fontWeight: FontWeight.bold,
          color: Color(0XFF446BD0), //Color(0XFFF28E48),
        ),
      ),
      Expanded(
        child: Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            onPressed: () {
              Get.to(() => PersonalInfo());
            },
            icon: Image.asset('assets/profileDark.png'),
          ),
        ),
      ),
    ]);
  }
}
