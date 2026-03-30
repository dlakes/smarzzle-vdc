// To parse this JSON data, use
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

// Function to convert JSON string to UserModel
UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

// Function to convert UserModel to JSON string
String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
    final User? user;

    UserModel({
        this.user,
    });

    UserModel copyWith({
        User? user,
    }) =>
        UserModel(
            user: user ?? this.user,
        );

    // Factory constructor to create UserModel from JSON
    factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    // Method to convert UserModel to JSON
    Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
    };
}

// Wallet class
class Wallet {
  String userId;
  double balance;
  String bankName;
  String bankCode;
  String accountNumber;
  String accountName;
  String accountReference;
  String currencyCode;
  String reservationReference;
  String customerEmail;
  String status;
  DateTime createdAt;

  Wallet({
    required this.userId,
    required this.balance,
    required this.bankName,
    required this.bankCode,
    required this.accountNumber,
    required this.accountName,
    required this.accountReference,
    required this.currencyCode,
    required this.reservationReference,
    required this.customerEmail,
    required this.status,
    required this.createdAt,
  });

  factory Wallet.fromJson(Map<String, dynamic> json) {
    return Wallet(
      userId: json['user_id'],
      balance: (json['balance'] as num).toDouble(),
      bankName: json['bankName'],
      bankCode: json['bankCode'],
      accountNumber: json['accountNumber'],
      accountName: json['accountName'],
      accountReference: json['accountReference'],
      currencyCode: json['currencyCode'],
      reservationReference: json['reservationReference'],
      customerEmail: json['customerEmail'],
      status: json['status'],
      createdAt: DateTime.parse(json['createdAt'])
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'balance': balance,
      'bankName': bankName,
      'bankCode': bankCode,
      'accountNumber': accountNumber,
      'accountName': accountName,
      'accountReference': accountReference,
      'currencyCode': currencyCode,
      'reservationReference': reservationReference,
      'customerEmail': customerEmail,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class User {
    final int? id;
    final String? firstname;
    final String? lastname;
    final String? email;
    final dynamic phoneNumber;
    final String? country;
    final String? address;
    final String? state;
    final bool? hasCompletedKyc;
    final String? uuid;
    final String? username;
    final String? dob;
    final String? postalCode;
    final String? isVerified;
    final String? bvn;
    final String? nin;
    final bool? isBvnVerified;
    final bool? isNinVerified;
    final String? createdAt;
    final Wallet? wallet;

    User({
        this.id,
        this.firstname,
        this.lastname,
        this.email,
        this.phoneNumber,
        this.country,
        this.address,
        this.state,
        this.hasCompletedKyc,
        this.uuid,
        this.username,
        this.dob,
        this.postalCode,
        this.isVerified,
        this.bvn,
        this.nin,
        this.isBvnVerified,
        this.isNinVerified,
        this.createdAt,
        this.wallet,
    });

    User copyWith({
        int? id,
        String? firstname,
        String? lastname,
        String? email,
        dynamic phoneNumber,
        String? country,
        String? address,
        String? state,
        bool? hasCompletedKyc,
        String? uuid,
        String? username,
        String? dob,
        String? postalCode,
        String? isVerified,
        String? bvn,
        String? nin,
        bool? isBvnVerified,
        bool? isNinVerified,
        String? createdAt,
        Wallet? wallet,
    }) =>
        User(
            id: id ?? this.id,
            firstname: firstname ?? this.firstname,
            lastname: lastname ?? this.lastname,
            email: email ?? this.email,
            phoneNumber: phoneNumber ?? this.phoneNumber,
            country: country ?? this.country,
            address: address ?? this.address,
            state: state ?? this.state,
            hasCompletedKyc: hasCompletedKyc ?? this.hasCompletedKyc,
            uuid: uuid ?? this.uuid,
            username: username ?? this.username,
            dob: dob ?? this.dob,
            postalCode: postalCode ?? this.postalCode,
            isVerified: isVerified ?? this.isVerified,
            bvn: bvn ?? this.bvn,
            nin: nin ?? this.nin,
            isBvnVerified: isBvnVerified ?? this.isBvnVerified,
            isNinVerified: isNinVerified ?? this.isNinVerified,
            createdAt: createdAt ?? this.createdAt,
            wallet: wallet ?? this.wallet,
        );

    // Factory constructor to create User from JSON
    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        firstname: json["firstname"],
        lastname: json["lastname"],
        email: json["email"],
        phoneNumber: json["phone_number"],
        country: json["country"],
        address: json["address"],
        state: json["state"],
        hasCompletedKyc: json["hasCompletedKYC"],
        uuid: json["uuid"],
        username: json["username"],
        dob: json["dob"],
        postalCode: json["postalCode"],
        isVerified: json["isVerified"],
        bvn: json["bvn"],
        nin: json["nin"],
        isBvnVerified: json["isBvnVerified"],
        isNinVerified: json["isNinVerified"],
        createdAt: json["createdAt"],
        wallet: json['wallet'] != null ? Wallet.fromJson(json['wallet']) : null,
    );

    // Method to convert User to JSON
    Map<String, dynamic> toJson() => {
        "id": id,
        "firstname": firstname,
        "lastname": lastname,
        "email": email,
        "phone_number": phoneNumber,
        "country": country,
        "address": address,
        "state": state,
        "hasCompletedKYC": hasCompletedKyc,
        "uuid": uuid,
        "username": username,
        "dob": dob,
        "postalCode": postalCode,
        "isVerified": isVerified,
        "bvn": bvn,
        "nin": nin,
        "isBvnVerified": isBvnVerified,
        "isNinVerified": isNinVerified,
        "createdAt": createdAt,
        "wallet": wallet,
    };
}
