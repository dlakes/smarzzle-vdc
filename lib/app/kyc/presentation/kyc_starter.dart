import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';

class KycStarterScreen extends StatefulWidget {
  @override
  _KycStarterScreenState createState() => _KycStarterScreenState();
}

class _KycStarterScreenState extends State<KycStarterScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            colors: [Color(0XFF10104F), Color(0XFF171593)]),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Row(children: [
              IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: SvgPicture.asset('assets/backArrow.svg'),
              ),
              const Text(
                "Back",
                style: TextStyle(
                  fontFamily: 'DMSans',
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ]),

            Spacer(),

            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Image.asset('assets/verified_account.png'),
            ),

              Padding(
                padding: const EdgeInsets.only(left: 25.0, top: 10.0),
                child: Text.rich(
                    TextSpan(
                      style: TextStyle(
                        fontSize: 10.0,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(
                          text: 'Complete your KYC verification\n\n',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                            color: Colors.white,
                            fontFamily: 'Inter',
                            fontSize: 20,
                          ),
                        ),
                        TextSpan(
                          text: "THIS WILL ENABLE YOU TO:\n\n",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontStyle: FontStyle.italic,
                            color:  Color(0XFF929292),
                            fontFamily: 'Inter',
                            fontSize: 13,
                          ),
                        ),
                
                        TextSpan(
                          text: "• Get a naira account wallet\n",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontStyle: FontStyle.italic,
                            color:  Colors.white,
                            fontFamily: 'Inter',
                            fontSize: 13,
                          ),
                        ),
                
                         TextSpan(
                          text: "• Get a US Dollar virtual card\n",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontStyle: FontStyle.italic,
                            color:  Colors.white,
                            fontFamily: 'Inter',
                            fontSize: 13,
                          ),
                        ),
                
                         TextSpan(
                          text: "• Pay bills and buy airtime\n",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontStyle: FontStyle.italic,
                            color:  Colors.white,
                            fontFamily: 'Inter',
                            fontSize: 13,
                          ),
                        ),
                
                         TextSpan(
                          text: "• and lot more",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontStyle: FontStyle.italic,
                            color:  Colors.white,
                            fontFamily: 'Inter',
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
              ),

                
            
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ElevatedButton(
                onPressed: () {
                  // Call the function to handle login
                  Get.toNamed('kyc_question');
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
                  "Begin KYC Verification",
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    //color: Colors.blue,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: () {
                  Get.back();
                },
                child: const Text(
                  "I'll do this later",
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
          ]),
        ),
      ),
    );
  }
}
