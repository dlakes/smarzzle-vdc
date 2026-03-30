import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/card/domain/controller/card_controller.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_bar.dart';
import 'package:smarzzle_app/core/constant/colors.dart';
import 'package:smarzzle_app/app/settings/presentation/components/settings_details.dart';
import 'package:smarzzle_app/services/logger_service.dart';

class Settings extends StatefulWidget {
  @override
  _SettingsState createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  void initState() {
    super.initState();
    // Add your initialization logic here
    log.d('inside inti state');
  }

  final CardController cardController = Get.put(CardController());

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        // Add your refresh logic here
        log.d('it is refreshing');
      },
      child: Scaffold(
        body: ListView(
          children: [
            DashboardBar(),
            Padding(
              padding: const EdgeInsets.only(left: 30.0, top: 30),
              child: Text(
                'Settings',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'DMSans',
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 5),

            SettingsDetails(
                icon: 'assets/settings/user.svg', title: 'My Accounts'),
            SettingsDetails(
                icon: 'assets/settings/lock.svg', title: 'Security Settings'),
            // SettingsDetails(
            //     icon: 'assets/settings/credit-card.svg',
            //     title: 'Payment Methods'),
            // SettingsDetails(
            //     icon: 'assets/settings/user.svg', title: 'Verification'),
            // SettingsDetails(
            //     icon: 'assets/settings/bookmark.svg', title: 'Beneficiaries'),
            // SettingsDetails(icon: 'assets/settings/sun.svg', title: 'Theme'),
            // SettingsDetails(
            //     icon: 'assets/settings/code.svg', title: 'Developers'),
            SettingsDetails(
                icon: 'assets/settings/bell.svg', title: 'Notification'),
          ],
        ),
      ),
    );
  }
}
