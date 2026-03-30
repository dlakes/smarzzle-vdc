import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smarzzle_app/app/card/domain/controller/card_controller.dart';

class DollarCard extends StatelessWidget {
  final id;
  final name;
  final pan;
  final cvv;
  final month;
  final year;
  final amount;
  final logo;

  DollarCard({
    required this.id,
    required this.name,
    required this.pan,
    required this.cvv,
    required this.month,
    required this.year,
    required this.amount,
    required this.logo,
    //required this.color
  });

  final CardController cardController = Get.put(CardController());

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Container(
      height: 178.0,
      width: 300.0,
      decoration: BoxDecoration(
        color: cardController.colours[id],
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset('assets/master_card.svg'),
                SizedBox(width: 120.0),
                Text(
                  '₦ $amount',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            SizedBox(height: 30.0),
            Row(children: [
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 5.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 5.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 5.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 22.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 5.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 5.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 5.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 22.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 5.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 5.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 5.0),
              Container(
                height: 7,
                width: 7,
                decoration: BoxDecoration(
                  color: Color(0XFF919191),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 22.0),
              Text(
                pan,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontWeight: FontWeight.normal,
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ]),
            SizedBox(height: 30.0),
            Row(
              children: [
                Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 10.0,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(
                        text: 'Card Holder\n',
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Color(0XFF929292),
                          fontFamily: 'DMSans',
                          fontSize: 11,
                        ),
                      ),
                      TextSpan(
                        text: name,
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Colors.white,
                          fontFamily: 'DMSans',
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 100.0),
                Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 10.0,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(
                        text: 'Expires\n',
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Color(0XFF929292),
                          fontFamily: 'DMSans',
                          fontSize: 11,
                        ),
                      ),
                      TextSpan(
                        text: '$month/$year',
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Colors.white,
                          fontFamily: 'DMSans',
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ));
  }
}
