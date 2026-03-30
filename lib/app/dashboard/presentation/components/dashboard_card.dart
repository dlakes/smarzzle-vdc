import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/app/dashboard/domain/controller/dashboard_controller.dart';
import 'package:smarzzle_app/app/settings/presentation/personal_info.dart';

class DashboardCard extends StatefulWidget {
  final String amount;
  final String greeting;

  const DashboardCard({
    required this.amount,
    required this.greeting,
  });

  @override
  _DashboardCardState createState() => _DashboardCardState();
}

class _DashboardCardState extends State<DashboardCard> {
  bool hideAmount = false;
  final DashboardController dashboardController =
      Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return 
    // Stack(alignment: Alignment.center, children: [
    //   Positioned(
    //     top: 50,
    //     child: 
        
        Container(
          decoration: BoxDecoration(
            color: const Color(0XFF446BD0),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          //padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () {},
                        icon: Image.asset('assets/bell.png'),
                        iconSize: 100,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                        onPressed: () {
                          Get.to(() => PersonalInfo());
                        },
                        icon: Image.asset('assets/profile.png'),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  children: [
                    Text(
                      widget.greeting,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: AppColors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 15.0, top: 20.0),
                child: Row(
                  children: [
                    Text(
                      hideAmount ? '₦*******' : widget.amount,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: AppColors.white,
                        fontSize: 32.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          hideAmount = !hideAmount;
                        });
                      },
                      icon: Image.asset(
                          hideAmount ? 'assets/eye.png' : 'assets/eye-off.png'),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 15.0, bottom: 20.0),
                child: Row(
                  children: [
                    Text(
                      'Wallet Balance',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: AppColors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      //),
    //   Positioned(
    //     top: 0,
    //     child: Container(
    //       width: 300,
    //       height: 150,
    //       decoration: const BoxDecoration(
    //         gradient:
    //             LinearGradient(colors: [Color(0XFF10104F), Color(0XFF171593)]),
    //       ),
    //     ),
    //   ),
    // ]
    
    
  }
}
