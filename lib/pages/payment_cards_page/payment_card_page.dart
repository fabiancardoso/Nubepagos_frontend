import 'package:flutter/material.dart';
import 'package:nubepagos/pages/payment_cards_page/desktop/desktop.dart';
import 'package:nubepagos/pages/payment_cards_page/mobile/mobile.dart';
import 'package:nubepagos/pages/payment_cards_page/tablet/tablet.dart';

class PaymentCardsPage extends StatefulWidget {
  const PaymentCardsPage({super.key});

  @override
  State<PaymentCardsPage> createState() => _PaymentCardsPageState();
}

class _PaymentCardsPageState extends State<PaymentCardsPage> {
  @override
  Widget build(BuildContext context) {
     final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopPaymentCardPage();
    }  
    if(screenWidth >= 600){
     return TabletPaymentCardsPage();
    }
    return MobilePaymentCardsPage();  
  }
}