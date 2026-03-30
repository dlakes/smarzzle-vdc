import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/card/domain/controller/card_controller.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:smarzzle_app/app/others/back_button_bar.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/transactions.dart';

class TransactionList extends StatefulWidget {

  @override
  _TransactionListState createState() => _TransactionListState();
}

class _TransactionListState extends State<TransactionList> {

  @override
  void initState() {
    super.initState();
    // Add your initialization logic here
    //log.d('inside inti state');
  }

  final CardController cardController = Get.put(CardController());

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

                BackButtonBar(title: 'Transactions'),
                
                Padding(
                  padding: const EdgeInsets.only(left: 30.0, top: 30),
                  child: Text(
                    'Transaction History',
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'DMSans',
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                // Padding(
                //   padding: const EdgeInsets.only(top: 20.0, bottom: 20.0),
                //   child: Image.asset(
                //     'assets/no_data_found.png',
                //     width: 375,
                //     height: 160,
                //   ),
                // ),

            SizedBox(height: 15.h),
            
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: cardController.transactions.length,
              itemBuilder: (context, index) {
                final transaction = cardController.transactions[index];
                return Transactions(
                  color: index % 2 == 0 ? Color(0XFFD9F6DC) : Color(0XFFF6D9D9),
                  iconType: transaction['iconType'],
                  type: transaction['type'],
                  title: transaction['title'],
                  description: transaction['description'],
                  amount: transaction['amount'],
                  date: transaction['date'],
                );
              },
            ),
              ],
            ),
          ),
        );
  }
}
