import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:flutter/material.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:smarzzle_app/app/card/presentation/bottom_sheet.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smarzzle_app/services/logger_service.dart';

//Card to screen
class DashboardScreen2 extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: RefreshIndicator(
      onRefresh: () async {
          log.d('refreshing in progress');
      },
      child: ListView(children: [

        DashboardBar(),

        Padding(
          padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
          child: 
          
          // Image.asset(
          //   'assets/dollarCard.png',
          //   //fit: BoxFit.cover,
          //   //width: 1000.0
          //   width: 375,
          //   height: 160,
          // ),
      
          SvgPicture.asset('assets/card38.svg'),
        ),
        Text(
          'You’ve not  created any Card yet!',
          textAlign: TextAlign.center,
          // style: TextStyle(
          //   fontFamily: 'Inter',
          //   fontSize: 20,
          //   fontWeight: FontWeight.bold,
          //   color: Color(0XFF446BD0), //Color(0XFFF28E48),
          // ),
        ),
        SizedBox(
          width: 130,
          height: 65,
          child: Padding(
            padding: const EdgeInsets.only( top:15.0, left: 110.0, right: 110.0),
            child: ElevatedButton(
              onPressed: () {
                // Call the function to handle login
                //Get.toNamed('/card_starter');
                createCardBottomSheet(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0XFF446BD0),
                foregroundColor: Color.fromARGB(255, 239, 238, 238),
                //minimumSize: Size(200, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                textStyle: TextStyle(fontSize: 20),
              ),
              child: Text(
                      "Create Card",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'DMSans',
                        fontWeight: FontWeight.bold,
                        color: Colors.white, //Color(0XFFF28E48),
                      ),
                    ),
            ),
          ),
        ),


        Padding(
            padding: const EdgeInsets.only(left: 30.0, top: 30),
            child: Text(
              'Transaction History',
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'DMSans',
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w500,
              ), // Adjust text style as needed
            )),
      
        Padding(
          padding: const EdgeInsets.only(top: 20.0, bottom: 20.0),
          child: Image.asset(
            'assets/no_data_found.png',
            //fit: BoxFit.cover,
            //width: 1000.0
            width: 375,
            height: 160,
          ),
        ),
      
        Text(
          'No Transactions yet. \n Your card transactions appears here',
          textAlign: TextAlign.center,
          // style: TextStyle(
          //   fontFamily: 'Inter',
          //   fontSize: 20,
          //   fontWeight: FontWeight.bold,
          //   color: Color(0XFF446BD0), //Color(0XFFF28E48),
          // ),
        ),
      ]),
    ));
  }
}