import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/routes/route_constants.dart';

class SplashScreen extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<SplashScreen> {
  
  @override
  void initState() {
    super.initState();
    // Delay for 2 seconds before navigating to the next screen
    Future.delayed(Duration(seconds: 2), () {
      //Get.offNamed(MyAppRouteConstants.landingRouteName);
      Get.offAllNamed(MyAppRouteConstants.landingRouteName);
    });
  }

  @override
  Widget build(BuildContext context) {
    var deviceData = (MediaQuery.of(context).size.height / 2) - 50;
    double deviceDataAsDouble = deviceData.toDouble();

    return Scaffold(
      body: Container(
        color: Color(0XFF446BD0), // Set the background color to blue
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: deviceDataAsDouble,
              ),
              const Text(
                "Smarzzle",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white, //Color(0XFFF28E48),
                ),
              ),
              const Spacer(),
              const Text(
                "Version 1.0.0",
                style: TextStyle(
                  fontSize: 20,
                  //fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
