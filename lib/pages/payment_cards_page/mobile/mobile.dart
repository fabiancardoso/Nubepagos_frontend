import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/core/states/states.dart';
import 'package:nubepagos/features/card/presentation/state_managers/card_state_manager.dart';
import 'package:nubepagos/features/card/presentation/widgets/payment_card_view/payment_card_view.dart';
import 'package:nubepagos/features/card/presentation/widgets/payment_carousel_view/payment_carousel_view.dart';
import 'package:nubepagos/pages/payment_cards_page/widget/body_payment_cards_view.dart';
import 'package:nubepagos/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';

class MobilePaymentCardsPage extends StatefulWidget {
  const MobilePaymentCardsPage({super.key});

  @override
  State<MobilePaymentCardsPage> createState() => _MobilePaymentCardsPageState();
}

class _MobilePaymentCardsPageState extends State<MobilePaymentCardsPage> {
  @override
  Widget build(BuildContext context) {
    final CardStateManager cardStateManager = Get.find();
    return Scaffold(
      appBar: AppBar(
        title: Text("Mis tarjetas"),
        centerTitle: true,
      ),
      body: BodyPaymentCardsView(leftPadding: 0, rightPadding: 0),
      bottomNavigationBar: AppBottomNavigationBar(),
    );
  }
}