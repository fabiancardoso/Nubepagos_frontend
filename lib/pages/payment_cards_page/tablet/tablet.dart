import 'package:flutter/material.dart';

import '../../../features/user/presenation/widgets/Drawer/app_drawer.dart';
import '../../../widgets/app_bars/tablet_app_bar.dart';
import '../widget/body_payment_cards_view.dart';

class TabletPaymentCardsPage extends StatefulWidget {
  const TabletPaymentCardsPage({super.key});

  @override
  State<TabletPaymentCardsPage> createState() => _TabletPaymentCardsPageState();
}

class _TabletPaymentCardsPageState extends State<TabletPaymentCardsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: TabletAppBar(),
      body: BodyPaymentCardsView(leftPadding: MediaQuery.sizeOf(context).width/5, rightPadding: MediaQuery.sizeOf(context).width/5),
    );
  }
}