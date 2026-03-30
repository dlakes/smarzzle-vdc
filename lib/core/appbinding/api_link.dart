import 'package:get_storage/get_storage.dart';

class SmarzzleApiLink {
  // Base URLs
  static String productionUrl =
      "https://gwongmfb.emergingafricagroup.com/secure/v1";
  static String baseUrl = productionUrl;

  //Onboarding
  static String login = "$baseUrl/login";
  static String register = "$baseUrl/register-account-1";
  static String verifyPhone = "$baseUrl/validate-phone-number";
  static String completeRegister = "$baseUrl/register-account-2";
  static String verifyBVN = "$baseUrl/verify-bvn";

  // Resend OTPS
  static String resendPhoneOtp = "$baseUrl/resend-otp-phonenumber";
  static String resendBvnOtp = "$baseUrl/resend-otp-bvn";
  static String resendForgotPassOtp = "$baseUrl/resend-otp-phonenumber";

  // Password
  static String passwordReset = "$baseUrl/password-reset";
  static String validatePassToken = "$baseUrl/validate-token";
  static String updatePassword = "$baseUrl/update-password";
  static String updateLoginPin = "$baseUrl/auth/update-login-pin";
  static String updateTransPin = "$baseUrl/auth/update-transaction-pin";

  // Support
  static String contactSupport = "$baseUrl/auth/contact-support";

  // Dashboard
  static String accountIndex = "$baseUrl/auth/account/index";
  static String setPin = "$baseUrl/auth/set-pin";
  static String generateAcctStatement = "$baseUrl/auth/generate-statement";

  // Transfer
  static String getAllBanks = "$baseUrl/auth/transfers/getBanks";
  static String nameEnquiry = "$baseUrl/auth/transfers/nameEnquiry";
  static String getAllBeneficiary = "$baseUrl/auth/account/beneficiary";
  static String interBankTransfer = "$baseUrl/auth/transfers/interBankTransfer";
  static String intraBankTransfer = "$baseUrl/auth/transfers/intraBankTransfer";

  // Bills Payment
  static String getAllBillers = "$baseUrl/auth/bills/getBillers";
  static String getSingleBillers = "$baseUrl/auth/bills/getBillerDetails";
  static String getAllBillersCat = "$baseUrl/auth/bills/getBillersCategory";
  static String getBillersByCat = "$baseUrl/auth/bills/getBillersByCategory/";
  static String getPaymentItem = "$baseUrl/auth/bills/getPaymentItems/";
  static String initiatePayment = "$baseUrl/auth/bills/initiatePayment";

  //Cards
  static String getCard = "$baseUrl/auth/bills/initiatePayment";
  static String fundCard = "$baseUrl/auth/bills/initiatePayment";
  static String requestCard = "$baseUrl/auth/bills/initiatePayment";
  static String updateCard = "$baseUrl/auth/bills/initiatePayment";
  static String getCardBalance = "$baseUrl/auth/bills/initiatePayment";
  static String activateOrBlockCard = "$baseUrl/auth/bills/initiatePayment";

  //Loan
  static String myLoan = "$baseUrl/auth/bills/initiatePayment";
  static String repayLoan = "$baseUrl/auth/bills/initiatePayment";
  static String loanType = "$baseUrl/auth/bills/initiatePayment";
  static String applyForLoan = "$baseUrl/auth/bills/initiatePayment";

  //Transaction
  static String allTransactions = "$baseUrl/auth/bills/initiatePayment";
  static String singleTransaction = "$baseUrl/auth/bills/initiatePayment";
  static String getAccountStatement = "$baseUrl/auth/bills/initiatePayment";
  static String getTransStatement = "$baseUrl/auth/bills/initiatePayment";
}

class GwongAuthorization {
  static Future<String?> getUserToken() async {
    String? token = await  GetStorage().read('token');
    return token;
  }

  static String gwongKey = "XXXX-YYYY-ZZZZ";
  static String signature =
      '2722c81aeb18dcc9311d3d70d0eba6446402446d5e253c300e4b2e1c862d2e8a';

  static Future<Map<String, String>> getAuthorization() async {
    String? authToken = await getUserToken();

    return {
      "Authorization": "Bearer $authToken",
      "Content-Type": "application/json",
      "signatures": signature,
    };
  }
}

class NewGwongAuthorization {
  static String signature = '2b72e1a-55d3-4afd-811f-63f24';

  static Future<String?> getUserToken() async {
    String? token = await GetStorage().read('token');
    // debuglog.d('User Token: $token');
    return token;
  }

  static Future<Map<String, String>> getAuthorization() async {
    String? authToken = await getUserToken();

    return {
      "Authorization": "Bearer $authToken",
      // "Content-Type": "application/json",
      'content-type': 'application/x-www-form-urlencoded',
      "Accept": "application/json",
      "signatures": signature,
    };
  }
}

class GwongAuthContentType {
  static String signature = '2b72e1a-55d3-4afd-811f-63f24';

  static Future<String?> getUserToken() async {
    String? token = await GetStorage().read('token');
    // debuglog.d('Login Token: $token');
    return token;
  }

  static Future<Map<String, String>> getAuthorization() async {
    String? authToken = await getUserToken();

    return {
      "Authorization": "Bearer $authToken",
      'content-type': 'application/x-www-form-urlencoded',
      "Accept": "application/json",
      "signatures": signature,
    };
  }
}

class GwongHeader {
  static String signatures = '2b72e1a-55d3-4afd-811f-63f24';
  static Map<String, String> getHeader() => {
        // 'content-type': 'application/json',
        'content-type': 'application/x-www-form-urlencoded',
        "Accept": "application/json",
        'signatures': signatures
      };
}
