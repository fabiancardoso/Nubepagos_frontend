import 'package:flutter/material.dart';
import 'package:nubepagos/widgets/app_bars/desktop_app_bar.dart';

import '../widget/body_payment_cards_view.dart';

class DesktopPaymentCardPage extends StatefulWidget {
  const DesktopPaymentCardPage({super.key});

  @override
  State<DesktopPaymentCardPage> createState() => _DesktopPaymentCardPageState();
}

class _DesktopPaymentCardPageState extends State<DesktopPaymentCardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesktopAppBar(),
      body: BodyPaymentCardsView(leftPadding: MediaQuery.sizeOf(context).width/3.2, rightPadding: MediaQuery.sizeOf(context).width/3.2),
    );
  }
}