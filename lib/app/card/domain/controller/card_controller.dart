import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smarzzle_app/app/card/data/model/card_model.dart';

class CardController extends GetxController {
  final current = 0.obs;
  final currentCardId = 0.obs;
  final cardState = true.obs;
  final isWidgetVisible = false.obs;

  final RxList<Map<String, dynamic>> list = <Map<String, dynamic>>[
  {
    'id': 0,
    'name': 'Ajob Femi',
    'pan': '5678',
    'cvv': '567',
    'month': 12,
    'year': 2003,
    'amount': '12,000.00',
    'logo': 'master',
  },
  {
    'id': 1,
    'name': 'Adewumi Alabi',
    'pan': '0000',
    'cvv': '789',
    'month': 1,
    'year': 2004,
    'amount': '23,000.00',
    'logo': 'master',
  },
  {
    'id': 2,
    'name': 'Ade Wunmi',
    'pan': '1111',
    'cvv': '345',
    'month': 1,
    'year': 2004,
    'amount': '10,000.00',
    'logo': 'master',
  },
  {
    'id': 3,
    'name': 'Ade Wunmi123',
    'pan': '9585',
    'cvv': '340',
    'month': 1,
    'year': 2004,
    'amount': '60,000.00',
    'logo': 'master',
  },
].obs;

  final List<Color> colours = [
    Colors.black,
    Colors.green,
    Colors.pink,
    Colors.red
  ];

  final Rx<CardModel> cardDetails = CardModel(
    0,
    '00',
    '00',
    '00',
    '00',
    '00',
    '0.00',
    'master',
  ).obs;

  final RxList<Map<String, dynamic>> transactions =
      RxList<Map<String, dynamic>>([
    {
      'color': 0,
      'iconType': 'assets/plus.png',
      'type': 'credit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 1,
      'iconType': 'assets/minus.png',
      'type': 'debit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 0,
      'iconType': 'assets/plus.png',
      'type': 'credit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 1,
      'iconType': 'assets/minus.png',
      'type': 'debit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 0,
      'iconType': 'assets/plus.png',
      'type': 'credit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 1,
      'iconType': 'assets/minus.png',
      'type': 'debit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 0,
      'iconType': 'assets/plus.png',
      'type': 'credit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 1,
      'iconType': 'assets/minus.png',
      'type': 'debit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 0,
      'iconType': 'assets/plus.png',
      'type': 'credit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 1,
      'iconType': 'assets/minus.png',
      'type': 'debit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 0,
      'iconType': 'assets/plus.png',
      'type': 'credit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
    {
      'color': 1,
      'iconType': 'assets/minus.png',
      'type': 'debit',
      'title': 'SATECHI',
      'description': '01ESA202010300732H',
      'amount': '₦28,435.97',
      'date': 'May 16, 2021',
    },
  ]);

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}

  void viewCardDetails(CardModel card) {
    cardDetails.value = CardModel(
      card.id,
      card.name,
      card.pan,
      card.cvv,
      card.month,
      card.year,
      card.amount,
      card.logo,
    );
  }

  void refreshCard(CardModel card) {
    cardDetails.value = CardModel(
      card.id,
      card.name,
      card.pan,
      card.cvv,
      card.month,
      card.year,
      card.amount,
      card.logo,
    );
  }

  void currentCard(int index) {
    current.value = index;
    var dat = list[index];
    cardState.value = false;

    cardDetails.value = CardModel(
      dat['id'],
      dat['name'],
      dat['pan'].toString(),
      dat['cvv'].toString(),
      dat['month'].toString(),
      dat['year'].toString(),
      dat['amount'].toString(),
      dat['logo'],
    );
  }

  void toggleVisibility() {
    isWidgetVisible.value = !isWidgetVisible.value;
  }

  void copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar(
      'Copied',
      'Text copied to clipboard',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}
