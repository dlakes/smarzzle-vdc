// Import necessary packages
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smarzzle_app/core/appbinding/connectivity_controller.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/transactions.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_card.dart';
import 'package:smarzzle_app/app/card/domain/controller/card_controller.dart';
import 'package:sticky_headers/sticky_headers.dart';
import 'package:smarzzle_app/app/dashboard/domain/controller/dashboard_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashboardScreen1 extends StatefulWidget {
  @override
  _DashboardScreen1State createState() => _DashboardScreen1State();
}

class _DashboardScreen1State extends State<DashboardScreen1> {
  final DashboardController dashboardController =
      Get.put(DashboardController());
  final CardController cardController = Get.put(CardController());

  @override
  void initState() {
    super.initState();
    dashboardController.dashboard();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            print('Refreshing in progress');
            dashboardController.dashboard();
            //print(dashboardController.userIndex.walletBalance);
          },
          child: SingleChildScrollView(child: _buildActivatedDashboard()),
        ),
      ),
    );
  }

  Widget _buildActivatedDashboard() {
    return StickyHeader(
      header: Obx(
        () => DashboardCard(
          amount:
              '₦${dashboardController.userIndex.user?.wallet?.balance ?? "0.00"}',
          greeting: 'Hi ${dashboardController.userIndex.user?.firstname}',
        ),
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
            child: Container(
              width: 355.0,
              height: 60.0,
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              decoration: BoxDecoration(
                color: Color(0XFFECF0FA),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildAccountInfo(
                          'Account Number',
                          dashboardController
                                  .userIndex.user?.wallet?.accountNumber ??
                              "XXX...XXXX"),
                      SvgPicture.asset('assets/line.svg'),
                      _buildAccountInfo(
                          'Bank Name',
                          dashboardController
                                  .userIndex.user?.wallet?.bankName ??
                              "**********"),
                      SvgPicture.asset('assets/line.svg'),
                      _buildAccountInfo(
                          'Account Name',
                          dashboardController
                                  .userIndex.user?.wallet?.accountName ??
                              "**********"),
                    ],
                  )),
            ),
          ),
          _buildQuickLinksSection(),
          _buildQuickLinksRow(),
          _buildTransactionHistorySection(),
          _buildTransactionList(),
        ],
      ),
    );
  }

  Widget _buildAccountInfo(String title, String value) {
    return Text.rich(
      TextSpan(
        style: TextStyle(fontSize: 10.0, color: Colors.black),
        children: [
          TextSpan(
            text: '$title\n',
            style: TextStyle(
              fontWeight: FontWeight.normal,
              color: AppColors.primaryColor,
              fontFamily: 'Inter',
              fontSize: 10,
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
              fontFamily: 'Inter',
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickLinksSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Quick Links',
                style: TextStyle(
                  fontFamily: 'Inter',
                  color: AppColors.primaryColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                'See More',
                style: TextStyle(
                  fontFamily: 'Inter',
                  color: AppColors.primaryColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickLinksRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildQuickLinkItem('Dollar Card', 'assets/credit-card.png', () {
            print('Dollar Card clicked!');
            dashboardController.onPageChanged(2);
          }),
          _buildQuickLinkItem('Bills Payment', 'assets/target.png', () {
            print('Bills Payment clicked!');
            Get.toNamed('/kyc_starter');
          }),
          _buildQuickLinkItem('Airtime & Data', 'assets/phone.png', () {
            print('Airtime & Data clicked!');
          }),
        ],
      ),
    );
  }

  Widget _buildQuickLinkItem(String title, String asset, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              height: 54.w,
              width: 54.h,
              decoration: BoxDecoration(
                color: Color(0XFFECF0FA),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Image.asset(asset),
              ),
            ),
            SizedBox(height: 5),
            Text(
              title,
              style: TextStyle(
                fontSize: 12.sp,
                fontFamily: 'Inter',
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionHistorySection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
      child: Row(
        children: [
          Text(
            'Transaction History',
            style: TextStyle(
              fontSize: 16,
              fontFamily: 'DMSans',
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: Text(
                  'See All',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color: AppColors.primaryColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  print('See All transactions clicked!');
                  Get.toNamed('/transaction_lists');
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionList() {
    return ListView.builder(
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
    );
  }

}
