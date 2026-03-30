import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/card/presentation/bottom_sheet.dart';
import 'package:smarzzle_app/app/settings/presentation/personal_info.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:smarzzle_app/services/logger_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashboardEmpty extends StatefulWidget {
  @override
  _DashboardEmptyState createState() => _DashboardEmptyState();
}

class _DashboardEmptyState extends State<DashboardEmpty> {
  bool hideAmount = false;
  var amount = '0.00';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(
                height: 170.sp,
              ),
              _buildQuickLinksSection(),
              _buildQuickLinksRow(),
              
              SizedBox(
                height: 20.sp,
              ),
              _buildTransactionHistorySection(),
              
              Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset('assets/no_transaction.png'),
                    SizedBox(height: 10),
                    Text(
                      'No recent transactions',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: Color(0XFFB39B9B),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Stack(
      clipBehavior: Clip.none,
      alignment: AlignmentDirectional.topStart,
      children: [
        Positioned(
          top: Get.height *
              0.15, // Adjust this value to overlap the green container
          left: 0,
          right: 0,
          child:  Container(
              //width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                    colors: [Color(0XFF10104F), Color(0XFF171593)]),
              ),
              padding: EdgeInsets.symmetric(
                  vertical: 15.0), // Adjust this value as needed
              child: Padding(
                padding: const EdgeInsets.only(left: 14, top: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      // GestureDetector(
                      //   onTap: () {
                      //     log.d("getting here");
                      //   },
                      //   child: 
                        Text(
                          'Gain access to additional account privileges',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            color: AppColors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      //),
                      IconButton(
                        onPressed: () {
                           log.d("getting here");
                        },
                        icon: SvgPicture.asset('assets/frontArrow.svg'),
                      ),
                    ]),

                    // SizedBox(height: 10),
                    Text(
                      'To unlock more features on Smarzzle, complete your KYC verification',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: AppColors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Image.asset('assets/verified_badge.png'),
                      ],
                    )
                  ],
                ),
              ),
            ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0XFF446BD0),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
          ),
          //padding: EdgeInsets.symmetric(vertical: 40.0), // Adjust this value as needed
          child: Column(
            children: [
              //_buildHeaderIcons(),
              _buildHeaderText(),
              _buildBalanceDisplay(),
              Padding(
                padding: EdgeInsets.only(left: 15.0, bottom: 10.0),
                child: Row(
                  children: [
                    Text(
                      'Wallet Balance',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: AppColors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderIcons() {
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: () {},
              icon: Image.asset('assets/bell.png'),
              iconSize: 100,
            ),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: () {
                Get.to(() => PersonalInfo());
              },
              icon: Image.asset('assets/profile.png'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderText() {
    return Padding(
      padding: EdgeInsets.only(left: 15.0, top: 15.0),
      child: Row(
        children: [
          Text(
            'Hello',
            style: TextStyle(
              fontFamily: 'Inter',
              color: AppColors.white,
              fontSize: 24.sp,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceDisplay() {
    return Padding(
      padding: EdgeInsets.only(left: 15.0, top: 20.0, bottom: 10.0),
      child: Row(
        children: [
          Text(
            hideAmount ? '₦*******' : '₦$amount',
            style: TextStyle(
              fontFamily: 'Inter',
              color: AppColors.white,
              fontSize: 32.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            onPressed: () {
              setState(() {
                hideAmount = !hideAmount;
              });
            },
            icon: Image.asset(
              hideAmount ? 'assets/eye.png' : 'assets/eye-off.png',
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
            completeKYCBottomSheet(context);
          }),
          _buildQuickLinkItem('Bills Payment', 'assets/target.png', () {
            log.d('Bills Payment clicked!');
            //Get.toNamed('/kyc_starter');
            completeKYCBottomSheet(context);
          }),
          _buildQuickLinkItem('Airtime & Data', 'assets/phone.png', () {
            //log.d('Airtime & Data clicked!');
            completeKYCBottomSheet(context);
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
                color: const Color(0XFFECF0FA),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Image.asset(asset),
              ),
            ),
            const SizedBox(height: 5),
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
              fontSize: 16.sp,
              fontFamily: 'DMSans',
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          
        ],
      ),
    );
  }
}
