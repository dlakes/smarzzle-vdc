import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:smarzzle_app/app/card/presentation/index.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smarzzle_app/app/card/domain/controller/card_controller.dart';
import 'package:smarzzle_app/services/logger_service.dart';
import 'components/transactions.dart';
import 'package:smarzzle_app/app/card/presentation/bottom_sheet.dart';

class DashboardScreen3 extends StatefulWidget {
  @override
  _DashboardScreen3State createState() => _DashboardScreen3State();
}

class _DashboardScreen3State extends State<DashboardScreen3> {
  final CardController cardController = Get.put(CardController());

  @override
  void initState() {
    super.initState();
    if (cardController.cardState.value) {
      cardController.currentCard(0);
    }
    
    log.d("********************************************");
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: RefreshIndicator(
      onRefresh: () async {
        log.d('refreshing in progress');
      },
      child: Obx(
        () => ListView(
          children: [
            DashboardBar(),
            Padding(
              padding: const EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Container(
                width: MediaQuery.of(context).size.width,
                child: CarouselSlider(
                  options: CarouselOptions(
                    height: 200,
                    enlargeCenterPage: true,
                    viewportFraction: 0.8,
                    aspectRatio: 2.0,
                    enableInfiniteScroll: false,
                    initialPage: cardController.current.value,
                    disableCenter: true,
                    onPageChanged: (index, reason) {
                      cardController.currentCard(index);
                    },
                  ),
                  items: cardController.list.value
                      .map(
                        (item) => DollarCard(
                          id: item['id'],
                          name: item['name'],
                          pan: item['pan'],
                          cvv: item['cvv'],
                          month: item['month'],
                          year: item['year'],
                          amount: item['amount'],
                          logo: item['logo'],
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            Visibility(
              visible: !cardController.isWidgetVisible.value,
              child: SizedBox(
                width: 50,
                height: 35,
                child: Padding(
                  padding: const EdgeInsets.only(left: 130.0, right: 130.0),
                  child: OutlinedButton(
                    onPressed: () {
                      cardController.toggleVisibility();
                      // Get.to(() => CardDetails(
                      //       id: cardController.cardDetails.value.id,
                      //       name: cardController.cardDetails.value.name,
                      //       pan: cardController.cardDetails.value.pan,
                      //       cvv: cardController.cardDetails.value.cvv,
                      //       month: cardController.cardDetails.value.month,
                      //       year: cardController.cardDetails.value.year,
                      //       amount: cardController.cardDetails.value.amount,
                      //       logo: cardController.cardDetails.value.logo,
                      //     ));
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
                      "View Card Details",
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
            ),
            Visibility(
              visible: cardController.isWidgetVisible.value,
              child: SizedBox(
                width: 50,
                height: 35,
                child: Padding(
                  padding: const EdgeInsets.only(left: 130.0, right: 130.0),
                  child: OutlinedButton(
                    onPressed: () {
                      cardController.toggleVisibility();
                      // Get.to(() => CardDetails(
                      //       id: cardController.cardDetails.value.id,
                      //       name: cardController.cardDetails.value.name,
                      //       pan: cardController.cardDetails.value.pan,
                      //       cvv: cardController.cardDetails.value.cvv,
                      //       month: cardController.cardDetails.value.month,
                      //       year: cardController.cardDetails.value.year,
                      //       amount: cardController.cardDetails.value.amount,
                      //       logo: cardController.cardDetails.value.logo,
                      //     ));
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
            ),
            SizedBox(height: 20.0),
            Visibility(
              visible: !cardController.isWidgetVisible.value,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      width: 100,
                      child: ElevatedButton(
                        onPressed: () {
                          fundBottomSheet(context);
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.all(10),
                          backgroundColor: Color(0XFF446BD0),
                          foregroundColor: Color.fromARGB(255, 239, 238, 238),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          textStyle: const TextStyle(fontSize: 12),
                        ),
                        child: const Text(
                          "Fund Card",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    SizedBox(
                      width: 100,
                      child: OutlinedButton(
                        onPressed: () {
                          successBottomSheet(context);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.all(10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          side: BorderSide(color: Colors.black),
                          textStyle: const TextStyle(fontSize: 12),
                        ),
                        child: const Text(
                          "Withdraw",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    SizedBox(
                      width: 100,
                      child: ElevatedButton(
                        onPressed: () {
                          freezeAccountBottomSheet(context);
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.all(10),
                          backgroundColor: Color(0XFFB20610),
                          foregroundColor: Color.fromARGB(255, 239, 238, 238),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          textStyle: const TextStyle(fontSize: 12),
                        ),
                        child: const Text(
                          "Freeze Card",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Visibility(
                visible: cardController.isWidgetVisible.value,
                child: Column(children: [
                  Padding(
                    padding:
                        EdgeInsets.only(left: 40.0, right: 40.0, bottom: 10.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text.rich(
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
                                      color: Color(0XFF49454F),
                                      fontFamily: 'DMSans',
                                      fontSize: 14,
                                    ),
                                  ),
                                  TextSpan(
                                    text: cardController.cardDetails.value.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: Color(0XFF000000),
                                      fontFamily: 'DMSans',
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: SizedBox(
                              width: 40.0,
                              height: 40.0,
                              child: IconButton(
                                onPressed: () {
                                  cardController.copyToClipboard(cardController.cardDetails.value.name);
                                },
                                icon: SvgPicture.asset('assets/copy.svg'),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                      padding: EdgeInsets.only(
                          left: 40.0, right: 40.0, bottom: 10.0),
                      child: Container(
                          color: const Color(0XFFE7E7E7),
                          height: 2,
                          width: 300)),
                  Padding(
                    padding:
                        EdgeInsets.only(left: 40.0, right: 40.0, bottom: 10.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text.rich(
                              TextSpan(
                                style: TextStyle(
                                  fontSize: 10.0,
                                  color: Colors.black,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Card Number\n',
                                    style: TextStyle(
                                      fontWeight: FontWeight.normal,
                                      color: Color(0XFF49454F),
                                      fontFamily: 'DMSans',
                                      fontSize: 14,
                                    ),
                                  ),
                                  TextSpan(
                                    text: cardController.cardDetails.value.pan,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: Color(0XFF000000),
                                      fontFamily: 'DMSans',
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: SizedBox(
                              width: 40.0,
                              height: 40.0,
                              child: IconButton(
                                onPressed: () {
                                  cardController.copyToClipboard(cardController.cardDetails.value.pan);
                                },
                                icon: SvgPicture.asset('assets/copy.svg'),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                      padding: EdgeInsets.only(
                          left: 40.0, right: 40.0, bottom: 10.0),
                      child: Container(
                          color: const Color(0XFFE7E7E7),
                          height: 2,
                          width: 300)),
                  Padding(
                    padding:
                        EdgeInsets.only(left: 40.0, right: 40.0, bottom: 10.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text.rich(
                              TextSpan(
                                style: TextStyle(
                                  fontSize: 10.0,
                                  color: Colors.black,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'CVV\n',
                                    style: TextStyle(
                                      fontWeight: FontWeight.normal,
                                      color: Color(0XFF49454F),
                                      fontFamily: 'DMSans',
                                      fontSize: 14,
                                    ),
                                  ),
                                  TextSpan(
                                    text: cardController.cardDetails.value.cvv,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: Color(0XFF000000),
                                      fontFamily: 'DMSans',
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: SizedBox(
                              width: 40.0,
                              height: 40.0,
                              child: IconButton(
                                onPressed: () {
                                  cardController.copyToClipboard(cardController.cardDetails.value.cvv);
                                },
                                icon: SvgPicture.asset('assets/copy.svg'),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ])),
            Padding(
              padding: const EdgeInsets.only(left: 30.0, top: 20),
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
    )
  );
  }
}
