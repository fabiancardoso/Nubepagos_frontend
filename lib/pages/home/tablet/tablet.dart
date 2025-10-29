import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/features/user/presenation/widgets/Drawer/app_drawer.dart';
import 'package:nubepagos/widgets/app_bars/tablet_app_bar.dart';

import '../../../features/account/presentation/state_managers/account_state_manager.dart';
import '../../../features/account/presentation/widgets/account_card/account_card_carousel.dart';
import '../../../features/card/presentation/widgets/to_cards_list_page_button/to_cards_list_page_button.dart';
import '../../../features/transaction/presentation/widgets/transaction_list_view.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class TabletHomePage extends StatefulWidget {
  const TabletHomePage({super.key});

  @override
  State<TabletHomePage> createState() => _TabletHomePageState();
}

class _TabletHomePageState extends State<TabletHomePage> {
  @override
  Widget build(BuildContext context) {
     final SignInStateManager signInStateManager = Get.find();
  final AccountStateManager accountStateManager = Get.find();
     WidgetsBinding.instance.addPostFrameCallback((_) async{
       await accountStateManager.fetch();
    });
    return Scaffold(
      drawer: AppDrawer(),
      appBar: TabletAppBar(),
      body: ListView(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Hola, ${signInStateManager.userModel!.name} ${signInStateManager.userModel!.lastname}"),
                  ToCardsListPageButton(width: 200, height: 50)
                ],
              ),
              AccountCardCarousel(
                width: MediaQuery.sizeOf(context).width/1.1168,
              ),
              TransactionListView(
                 rightPadding: 0,
                 leftPadding: 0,
              )
            ],
          ),
        ],
      ),
    );
  }
}