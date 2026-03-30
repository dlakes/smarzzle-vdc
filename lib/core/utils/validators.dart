import 'package:get/utils.dart';
import 'package:number_display/number_display.dart';

class Validator {
  static final display = createDisplay(
    length: 10,
    decimal: 2,
    decimalPoint: '.',
    roundingType: RoundingType.floor,
  );

  static String? isAccountNumber(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (value!.length != 10) {
      return 'This must be 10 digit long';
    }
    return null;
  }

  static String? isName(String? value) {
    String patttern =
        r"^([a-zA-Z]{2,}\s[a-zA-z]{1,}'?-?[a-zA-Z]{2,}\s?([a-zA-Z]{1,})?)";
    RegExp regExp = RegExp(patttern);
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!regExp.hasMatch(value!)) {
      return 'Please enter valid Full name';
    }
    return null;
  }

  static String? isFirstName(String? value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    // r"^([a-zA-Z]{2,}\s[a-zA-z]{1,}'?-?[a-zA-Z]{2,}\s?([a-zA-Z]{1,})?)";
    RegExp regExp = RegExp(pattern);
    if (value!.isEmpty) {
      return 'This field is required';
    } else if (value.length != 3 || value.length < 3) {
      return 'This field is required';
    } else if (!regExp.hasMatch(value)) {
      return 'Please enter valid First name';
    }
    return null;
  }

  static String? isLastName(String? value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    // r"^([a-zA-Z]{2,}\s[a-zA-z]{1,}'?-?[a-zA-Z]{2,}\s?([a-zA-Z]{1,})?)";
    RegExp regExp = RegExp(pattern);
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!regExp.hasMatch(value!)) {
      return 'Please enter valid Last name';
    }
    return null;
  }

  static String? isEmail(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isEmail(value!.trim())) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? isPhone(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isNumericOnly(value!.trim()) ||
        !GetUtils.isLengthEqualTo(value.trim(), 11)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  static String? isCharPhone(String? value) {
    String char = r'[+]';
    RegExp specialChar = RegExp(char);
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!specialChar.hasMatch(value!.trim())) {
      return 'Please add +234 in front';
    } else if (!GetUtils.isLengthEqualTo(value.trim(), 14)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  static String? isReferrerCode(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isNumericOnly(value!.trim()) ||
        !GetUtils.isLengthEqualTo(value.trim(), 10)) {
      return '';
    }
    return null;
  }

  static String? isIDNumber(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isNumericOnly(value!.trim())) {
      return 'Enter a valid ID Number';
    }
    return null;
  }

  static String? isCard(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isNumericOnly(value!.trim()) ||
        !GetUtils.isLengthEqualTo(value.trim(), 11)) {
      return 'Please enter a valid details';
    }
    return null;
  }

  static String? isNIN(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isNumericOnly(value!.trim())) {
      return 'Field contains number only';
    } else if (!GetUtils.isLengthEqualTo(value.trim(), 11)) {
      return 'Please enter a valid NIN number';
    }
    return null;
  }

  static String? isBVN(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isNumericOnly(value!.trim())) {
      return 'Field contains number only';
    } else if (!GetUtils.isLengthEqualTo(value.trim(), 11)) {
      return 'Please enter a valid BVN number';
    }
    return null;
  }

  static String? isPassword(String? value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    String digit = r'\d';
    String char = r'[`~!@#$%\^&*\(\)_+\\\-={}\[\]\/.,<>;]';

    RegExp upperCase = RegExp(pattern, caseSensitive: true);
    RegExp oneDigit = RegExp(digit);
    RegExp specialChar = RegExp(char);

    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isLengthGreaterOrEqual(value, 6)) {
      return 'Password must be at least 6 characters long';
    } else if (!GetUtils.hasCapitalletter(value!.trim())) {
      return 'Password must be have a capital letter';
    } else if (!upperCase.isCaseSensitive) {
      return 'Password must have at least uppercase letter';
    } else if (!oneDigit.hasMatch(value.trim())) {
      return 'Password must have at least a digit';
    } else if (!specialChar.hasMatch(value)) {
      return 'Password must have at least one special character';
    }
    return null;
  }

  static String? isReturningPassword(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isLengthGreaterOrEqual(value, 6)) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }

  static String? isOldPassword(String? value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    String digit = r'\d';
    String char = r'[`~!@#$%\^&*\(\)_+\\\-={}\[\]\/.,<>;]';

    RegExp upperCase = RegExp(pattern, caseSensitive: true);
    RegExp oneDigit = RegExp(digit);
    RegExp specialChar = RegExp(char);

    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isLengthGreaterOrEqual(value, 6)) {
      return 'Password must be at least 6 characters long';
    } else if (!GetUtils.hasCapitalletter(value!.trim())) {
      return 'Password must be have a capital letter';
    } else if (!upperCase.isCaseSensitive) {
      return 'Password must have at least uppercase letter';
    } else if (!oneDigit.hasMatch(value.trim())) {
      return 'Password must have at least a digit';
    } else if (!specialChar.hasMatch(value)) {
      return 'Password must have at least one special character';
    }
    return null;
  }

  static String? isNewPassword(String? value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    String digit = r'\d';
    String char = r'[`~!@#$%\^&*\(\)_+\\\-={}\[\]\/.,<>;]';

    RegExp upperCase = RegExp(pattern, caseSensitive: true);
    RegExp oneDigit = RegExp(digit);
    RegExp specialChar = RegExp(char);

    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isLengthGreaterOrEqual(value, 6)) {
      return 'Password must be at least 6 characters long';
    } else if (!GetUtils.hasCapitalletter(value!.trim())) {
      return 'Password must be have a capital letter';
    } else if (!upperCase.isCaseSensitive) {
      return 'Password must have at least uppercase letter';
    } else if (!oneDigit.hasMatch(value.trim())) {
      return 'Password must have at least a digit';
    } else if (!specialChar.hasMatch(value)) {
      return 'Password must have at least one special character';
    }
    return null;
  }

  static String? isConfirmPassword(String? value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    String digit = r'\d';
    String char = r'[`~!@#$%\^&*\(\)_+\\\-={}\[\]\/.,<>;]';

    RegExp upperCase = RegExp(pattern, caseSensitive: true);
    RegExp oneDigit = RegExp(digit);
    RegExp specialChar = RegExp(char);

    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isLengthGreaterOrEqual(value, 6)) {
      return 'Password must be at least 6 characters long';
    } else if (!GetUtils.hasCapitalletter(value!.trim())) {
      return 'Password must be have a capital letter';
    } else if (!upperCase.isCaseSensitive) {
      return 'Password must have at least uppercase letter';
    } else if (!oneDigit.hasMatch(value.trim())) {
      return 'Password must have at least a digit';
    } else if (!specialChar.hasMatch(value)) {
      return 'Password must have at least one special character';
    }
    return null;
  }

  static String? isAddress(String? value) {
    if (value?.isEmpty ?? true) {
      return 'This field is required';
    } else if (!GetUtils.isLengthGreaterThan(value, 4)) {
      return 'Please enter a valid Address';
    }
    return null;
  }

  static String? isNotEmpty(String? value) {
    if (GetUtils.isNullOrBlank(value)!) {
      return 'This field is required';
    }
    return null;
  }

  static String? isOptional(String? value) {
    if (!GetUtils.isBlank(value)! && value!.length != 7) {
      return 'RC Number must be seven digit long';
    }
    return null;
  }

  // static String? investAmount(String? value) {
  //   if (value!.isEmpty) {
  //     return 'This field is required';
  //   } else if (value.isNotEmpty) {
  //     return ('Min. Investment is: ₦${display(_investmentController.viewInvestment.value!.success!.minimumInvestment)}');
  //   }
  //   return null;
  // }

  static String? isInviteCode(String value) {
    if (value.isNotEmpty && value.length != 6) {
      return 'Invite code must be six characters long';
    }
    return null;
  }

  static String? isPromoCode(String value) {
    if (value.isEmpty || value.length != 6) {
      return 'Promo code must be six characters long';
    }
    return null;
  }

  static String? isPinCode(String? value) {
    if (value!.isEmpty || value.length != 5) {
      return 'Transaction pin must be 5 characters long';
    }
    return null;
  }

  static investAmount({required String value}) {
    if (value.isEmpty) {
      return 'Value cannot be empty';
    } else {
      value;
    }
    return null;
  }

  static String? investAmountValidator(String? value, context) {
    if (value == null || value.isEmpty) {
      return 'Value cannot be empty';
    }

    // Additional validation logic here

    return null; // Return null if validation passes
  }
}
