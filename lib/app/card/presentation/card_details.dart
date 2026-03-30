import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/card/data/model/card_model.dart';
import 'package:smarzzle_app/app/card/presentation/index.dart';
import 'package:smarzzle_app/app/card/domain/controller/card_controller.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:smarzzle_app/services/logger_service.dart';

class CardDetails extends StatefulWidget {
  final int id;
  final String name;
  final String pan;
  final String cvv;
  final String month;
  final String year;
  final String amount;
  final String logo;

  CardDetails({
    required this.id,
    required this.name,
    required this.pan,
    required this.cvv,
    required this.month,
    required this.year,
    required this.amount,
    required this.logo,
  });

  @override
  _CardDetailsState createState() => _CardDetailsState();
}

class _CardDetailsState extends State<CardDetails> {
  @override
  void initState() {
    super.initState();
    // Add your initialization logic here

    log.d('inside inti state');
    log.d(widget.id);

    cardController.viewCardDetails(CardModel(widget.id, widget.name, widget.pan,
        widget.cvv, widget.month, widget.year, widget.amount, widget.logo));
  }

  final CardController cardController = Get.put(CardController());

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
        onRefresh: () async {
          // Add your refresh logic here
          log.d('it is refreshing');

          cardController.refreshCard(CardModel(1, 'Femi Dele', '3459', '013',
              '12', '2030', '10,000.00', 'master'));

          
        },
        child: Scaffold(
            body: ListView(
              children: [
                DashboardBar(),
                Padding(
                  padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                  child: DollarCard(
                    // id: cardController.cardDetails.value.id,
                    // name: cardController.cardDetails.value.name,
                    // pan: cardController.cardDetails.value.pan,
                    // cvv: cardController.cardDetails.value.cvv,
                    // month: cardController.cardDetails.value.month,
                    // year: cardController.cardDetails.value.year,
                    // amount: cardController.cardDetails.value.amount,
                    // logo: cardController.cardDetails.value.logo,
                    id: widget.id,
                    name: widget.name,
                    pan: widget.pan,
                    cvv: widget.cvv,
                    month: widget.month,
                    year: widget.year,
                    amount: widget.amount,
                    logo: widget.logo,
                  ),
                ),
                SizedBox(
                  width: 50,
                  height: 35,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 130.0),
                    child: OutlinedButton(
                      onPressed: () {
                        // Handle button press to go back
                        Get.back();
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.all(12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        side: BorderSide(color: Colors.black),
                        textStyle: const TextStyle(fontSize: 14),
                      ),
                      child: const Text(
                        "Hide Details",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          fontFamily: 'DMSans',
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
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
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20.0, bottom: 20.0),
                  child: Image.asset(
                    'assets/no_data_found.png',
                    width: 375,
                    height: 160,
                  ),
                ),
                Text(
                  'No Transactions yet. \n Your card transactions appears here',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
  }
}
