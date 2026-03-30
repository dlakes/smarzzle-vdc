import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:smarzzle_app/app/dashboard/presentation/components/dashboard_empty.dart';
import 'dashboard_screen1.dart';
import 'dashboard_screen2.dart';
import 'dashboard_screen3.dart';
import 'dashboard_screen4.dart';
import 'package:smarzzle_app/app/dashboard/domain/controller/dashboard_controller.dart';

class Dashboard extends StatefulWidget {
  @override
  _DashboardState createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final DashboardController dashboardController =
      Get.put(DashboardController());

  final List<Widget> _screens = [
    DashboardScreen1(),
    DashboardScreen2(),
    DashboardScreen3(),
    DashboardScreen4(),
  ];

  @override
  void initState() {
    super.initState();
  }

  Future<bool> _onWillPop(BuildContext context) async {
    return (await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Are you sure?'),
            content: Text('Do you want to log out?'),
            actions: <Widget>[
              TextButton(
                onPressed: () => Get.back(),
                child: Text('No'),
              ),
              TextButton(
                onPressed: () => Get.toNamed('/login'),
                child: Text('Yes'),
              ),
            ],
          ),
        )) ??
        false; // Returning false if showDialog returns null
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        onPopInvoked: (bool) => _onWillPop(context),
        child: Obx(() => Scaffold(
              body: _screens[dashboardController.selectedIndex
                  .value], // Access selectedIndex using controller
              bottomNavigationBar: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                showUnselectedLabels: false,
                showSelectedLabels: false,
                elevation: 8.0,
                items: [
                  BottomNavigationBarItem(
                    icon:  Image.asset('assets/homeIcon.png'),
                    activeIcon: Image.asset('assets/homeIconActive.png'),
                    label: "Home",
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset('assets/card.png'),
                    activeIcon: Image.asset('assets/cardActive.png'),
                    label: "Card",
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset('assets/dollar.png'),
                    label: "Dollar",
                    activeIcon: Image.asset('assets/dollarActive.png'),
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset('assets/star.png'),
                    activeIcon: Image.asset('assets/starActive.png'),
                    label: "Profile",
                  ),
                ],
                currentIndex: dashboardController.selectedIndex
                    .value, // Access selectedIndex using controller
                onTap: dashboardController
                    .onPageChanged, // Access onPageChanged using controller
              ),
            )));
  }
}
