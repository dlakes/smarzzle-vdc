import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../constant/colors.dart';

extension ListExtensions<T> on List<T> {
  T? element(int index) {
    if (index >= 0 && length > index) return this[index];
    return null;
  }
}

extension DoubleTransform on double {
  String moneyFomart() {
    var amount = roundToDouble();
    // if (amount == null) {
    //   return "0.00";
    // }
    try {
      final formatCurrency = NumberFormat("#,##0", "en_US");
      return formatCurrency.format(amount);
    } catch (e) {
      return amount.toString();
    }
  }

  /* String currencyFormat(BuildContext context) {
    Locale locale = Localizations.localeOf(context);

    var format =
        NumberFormat.simpleCurrency(locale: Platform.localeName, name: 'NGN');

    var amount = this.roundToDouble();
    // if (amount == null) {
    //   return "0.00";
    // }
    try {
      final formatCurrency = NumberFormat("#,###.00", "en_US");
      return format.currencySymbol + formatCurrency.format(amount);
    } catch (e) {
      return amount.toString();
    }
  } */
}

extension ImageIcon2 on ImageIcon {
  static ImageIcon asset(
    String assetName, {
    final Key? key,
    final double? size,
    final Color? color,
    final String? semanticLabel,
  }) {
    return ImageIcon(
      AssetImage(assetName),
      key: key,
      size: size,
      color: color,
      semanticLabel: semanticLabel,
    );
  }
}

// extension buttonPro on ButtonStyleButton {
//   Widget get shrink => Center(child: this);
// }

// extension Sdd on AssetImage {
//   Widget get icon {
//     return ImageIcon(
//       this,
//     );
//   }
// }

extension ColumnPro on Column {
  Widget get scrolls => SingleChildScrollView(child: this);
}

extension buttonPro on ButtonStyleButton {
  Widget get center => Center(child: this);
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

  String get jmFomart => DateFormat.jm().format(this); //"6:00 AM"

  String get yMMMdFomart => DateFormat.yMMMd().format(this);
}

extension timeOfDay on TimeOfDay {
  TimeOfDay toUtc() {
    final now = DateTime.now();
    final dt = now.setTimeOfDay(this).toUtc();
    return TimeOfDay.fromDateTime(dt);
  }
}

void showErrorSnackbar(String message) {
  Get.showSnackbar(
    GetSnackBar(
      title: 'Alert',
      message: message,
      duration: const Duration(seconds: 1),
      backgroundColor: AppColors.errorColor,
      snackPosition: SnackPosition.TOP,
    ),
  );
}

void showSuccessSnackbar(String? title, String message) {
  Get.showSnackbar(
    GetSnackBar(
      title: title ?? '',
      message: message,
      duration: const Duration(seconds: 1),
      backgroundColor: AppColors.successColor,
      snackPosition: SnackPosition.TOP,
    ),
  );
}

Future showMessage(msg, {bool clear = false}) {
  if (clear) Get.close(1);

  Get.showSnackbar(
    GetSnackBar(
      message: msg,
      duration: const Duration(seconds: 5),
      backgroundColor: Colors.green,
      snackPosition: SnackPosition.TOP,
    ),
  );

  return Future.delayed(const Duration(seconds: 1));
}

Future showErrorMessage(msg, {bool clear = false}) {
  if (clear) Get.close(1);

  Get.showSnackbar(
    GetSnackBar(
      message: msg,
      duration: const Duration(seconds: 5),
      backgroundColor: AppColors.errorColor,
      snackPosition: SnackPosition.TOP,
    ),
  );

  return Future.delayed(const Duration(seconds: 1));
}

void get showLoadingState {
  if (kDebugMode) {
    // debuglog.d('object');
    // log.d(Get.isDialogOpen);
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

String formatTimeOfDay(TimeOfDay tod) {
  final now = DateTime.now();
  var dt = DateTime(now.year, now.month, now.day, tod.hour, tod.minute);

  final format = DateFormat.jm(); //"6:00 AM"
  return format.format(dt);
}

// String getTimeAgo(String time) {
//   return timeago.format(DateTime.parse(time), locale: 'en_short');
// }

extension DateStringExtension on String {
  static String displayTimeAgoFromTimestamp(String timestamp) {
    final year = int.parse(timestamp.substring(0, 4));
    final month = int.parse(timestamp.substring(5, 7));
    final day = int.parse(timestamp.substring(8, 10));
    final hour = int.parse(timestamp.substring(11, 13));
    final minute = int.parse(timestamp.substring(14, 16));

    final DateTime itemDate = DateTime(year, month, day, hour, minute);
    final int diffInHours = DateTime.now().difference(itemDate).inHours;

    String timeAgo = '';
    String timeUnit = '';
    int timeValue = 0;

    if (diffInHours < 1) {
      final diffInMinutes = DateTime.now().difference(itemDate).inMinutes;
      timeValue = diffInMinutes;
      timeUnit = 'minute';
    } else if (diffInHours < 24) {
      timeValue = diffInHours;
      timeUnit = 'hour';
    } else if (diffInHours >= 24 && diffInHours < 24 * 7) {
      timeValue = (diffInHours / 24).floor();
      timeUnit = 'day';
    } else if (diffInHours >= 24 * 7 && diffInHours < 24 * 30) {
      timeValue = (diffInHours / (24 * 7)).floor();
      timeUnit = 'week';
    } else if (diffInHours >= 24 * 30 && diffInHours < 24 * 12 * 30) {
      timeValue = (diffInHours / (24 * 30)).floor();
      timeUnit = 'month';
    } else {
      timeValue = (diffInHours / (24 * 365)).floor();
      timeUnit = 'year';
    }

    timeAgo = '$timeValue $timeUnit';
    timeAgo += timeValue > 1 ? 's' : '';

    return '$timeAgo ago';
  }
}

String convertStringToDateTime(String date) {
  return DateFormat.yMMMd()
      .format(DateTime.parse(date).add(const Duration(hours: 1)));
}

String convertStringTime(String date, {int hours = 1}) {
  return DateFormat.jm()
      .format(DateTime.parse(date).add(Duration(hours: hours)));
}

extension DateUtils on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return now.day == day && now.month == month && now.year == year;
  }

  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return tomorrow.day == day &&
        tomorrow.month == month &&
        tomorrow.year == year;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return yesterday.day == day &&
        yesterday.month == month &&
        yesterday.year == year;
  }

  String get readable => DateFormat.yMMMd().format(this);
}
