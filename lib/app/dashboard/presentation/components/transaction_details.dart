import 'package:flutter/material.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:smarzzle_app/app/others/back_button_bar.dart';

class TransactionDetails extends StatefulWidget {
  final String type;
  final String title;
  final String description;
  final String amount;
  final String date;

  const TransactionDetails({
    required this.type,
    required this.title,
    required this.description,
    required this.amount,
    required this.date,
  });

  @override
  _TransactionDetailsState createState() => _TransactionDetailsState();
}

class _TransactionDetailsState extends State<TransactionDetails> {
  @override
  void initState() {
    super.initState();
    // Add your initialization logic here
    // log.d('inside inti state');
    // log.d(widget.type);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        // Add your refresh logic here
        //log.d('it is refreshing');
      },
      child: Scaffold(
        body: ListView(
          children: [
            DashboardBar(),
            BackButtonBar(title: 'Transaction Details'),
            Padding(
              padding: const EdgeInsets.only(
                top: 30.0,
                left: 20.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Transaction Date",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  Text(
                    "Mar 25, 2024 6:24 pm",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Text(
                    "Transaction Type",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  Text(
                    widget.type,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: widget.type == 'credit' ? Color(0XFF00BF13) : Colors.red,
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Text(
                    "Amount",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  Text(
                    "\$"+widget.amount,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Text(
                    "Description",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  Text(
                    widget.description,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Text(
                    "Account Number",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  Text(
                    "0103456970",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Text(
                    "Account Name",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  Text(
                    "Adewumi Alabi",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Text(
                    "Transaction Status",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Color(0XFF446BD0),
                    ),
                  ),
                  SizedBox(height: 8.0),

                  Container(
                    height: 25,
                    width: 140,
                    decoration: BoxDecoration(
                      color: Color(0XFFEB001B),
                      borderRadius: BorderRadius.circular(
                          8), // Adjust the value as needed for desired rounding
                    ),
                    child: Center(
                      child: Text(
                        "Successful",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
