import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:number_display/number_display.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constant/colors.dart';

class Utils {
  static GlobalKey<NavigatorState> mainListNav = GlobalKey();
  static GlobalKey<NavigatorState> mainAppNav = GlobalKey();

  static Future<void> urlLauncher(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw 'Could not launch $url';
    }
  }

  static String deviceSuffix(BuildContext context) {
    String deviceSuffix = '';
    TargetPlatform platform = Theme.of(context).platform;
    switch (platform) {
      case TargetPlatform.android:
        deviceSuffix = '_android';
        break;
      case TargetPlatform.iOS:
        deviceSuffix = '_ios';
        break;
      default:
        deviceSuffix = '';
        break;
    }

    return deviceSuffix;
  }

  static final display = createDisplay(
    roundingType: RoundingType.floor,
    length: 15,
    decimal: 5,
  );

  // static final _investmentController = Get.find<InvestmentRepository>();
  // static formatPrice(dynamic price) =>
  //     '${_investmentController.allInvestment.single.offerPrice} ${display(price)}';
}

extension MyDateTimeExtension on DateTime {
  /// Custom made extension to format Date from ISO string to dd/MM/yy
  String? formatDate({String pattern = "MM-dd-yyyy"}) {
    return "${DateFormat(pattern).format(this)}";
  }
}

doAfterBuild(VoidCallback callback) {
  SchedulerBinding.instance.addPostFrameCallback((_) {
    callback.call();
  });
}

void get showLoadingState {
  if (kDebugMode) {
    //log.d(Get.isDialogOpen);
  }
  Get.dialog(
    const Center(
      child: SpinKitCircle(
        color: AppColors.primaryColor,
      ),
    ),
    barrierColor: Colors.white70,
    barrierDismissible: true,
  );
}

extension dateTime on DateTime {
  DateTime setTimeOfDay(TimeOfDay timeOfDay) => DateTime(
        year,
        month,
        day,
        timeOfDay.hour,
        timeOfDay.minute,
        second,
        millisecond,
        microsecond,
      );

  String get yMMMMEEEEdfomart => DateFormat.yMMMMEEEEd().format(this);

  String get yMMMEdfomart => DateFormat.yMMMEd().format(this);

  String get yMEdfomart => DateFormat.yMEd().format(this);

  String get jmFomart => DateFormat.jm().format(this); //"6:00 AM"

  String get yMMMdFomart => DateFormat.yMMMd().format(this);

  String get yMdFomart => DateFormat('yyyy-MM-dd').format(this);
}
