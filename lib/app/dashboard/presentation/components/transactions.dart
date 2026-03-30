import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/transaction_details.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class Transactions extends StatefulWidget {
  final Color color;
  final String iconType;
  final String type;
  final String title;
  final String description;
  final String amount;
  final String date;

  const Transactions(
      {
        required this.color,
      required this.iconType,
      required this.type,
      required this.title,
      required this.description,
      required this.amount,
      required this.date});

  @override
  _TransactionsState createState() => _TransactionsState();
}

class _TransactionsState extends State<Transactions> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 30.0, bottom: 20.0),
      child: GestureDetector(
          onTap: () {
            // Add your click action here
            // log.d('Container clicked!');

            // log.d(widget.type);
            // log.d(widget.title);
        
            Get.to(() => TransactionDetails(
                             type: widget.type,
                            title: widget.title,
                            description: widget.description,
                            amount: widget.amount,
                            date: widget.date
                          ));
          },
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    height: 36.h,
                    width: 36.w,
                    decoration: BoxDecoration(
                      color: widget.color,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset(widget.iconType),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 16.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: 'DMSans',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    widget.description,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontFamily: 'DMSans',
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
              SizedBox(width: 48.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      widget.amount,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontFamily: 'Inter',
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    Text(
                      widget.date,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontFamily: 'DMSans',
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }
}
