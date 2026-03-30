// import 'dart:async';

// import 'package:eac_wealth/gwong/app/screens/dashboard/logic/controller/home_controller.dart';
// import 'package:flutter/foundation.dart';

// /// Service for handling user auto logout based on user activity
// class AutoLogoutService {
//   static Timer? _timer;
//   static const autoLogoutTimer = 5;
//   // Instance of authentication service, prefer singleton
//   final HomeController _authService = HomeController();

//   /// Resets the existing timer and starts a new timer
//   void startNewTimer() {
//     stopTimer();
//     if (_authService.isUserLoggedIn()) {
//       _timer = Timer.periodic(const Duration(minutes: autoLogoutTimer), (_) {
//         timedOut();
//       });
//     }
//   }

//   /// Stops the existing timer if it exists
//   void stopTimer() {
//     if (_timer != null || (_timer?.isActive != null && _timer!.isActive)) {
//       _timer?.cancel();
//     }
//   }

//   /// Track user activity and reset timer
//   void trackUserActivity([_]) async {
//     if (kDebugMode) {
//       debuglog.d('User Activity Detected!');
//     }
//     if (_authService.isUserLoggedIn() && _timer != null) {
//       startNewTimer();
//     }
//   }

//   /// Called if the user is inactive for a period of time and opens a dialog
//   Future<void> timedOut() async {
//     stopTimer();
//     if (_authService.isUserLoggedIn()) {
//       // Logout the user and pass the reason to the Auth Service
//       _authService.logOut(reason: 'auto- cause of inactivity');
//     }
//   }
// }
