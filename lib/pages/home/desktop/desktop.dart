import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/features/user/presenation/widgets/Drawer/app_drawer.dart';
import 'package:nubepagos/widgets/app_bars/desktop_app_bar.dart';

import '../../../features/account/presentation/state_managers/account_state_manager.dart';
import '../../../features/account/presentation/widgets/account_card/account_card_carousel.dart';
import '../../../features/card/presentation/widgets/to_cards_list_page_button/to_cards_list_page_button.dart';
import '../../../features/transaction/presentation/widgets/transaction_list_view.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class DesktopHomePage extends StatefulWidget {
  const DesktopHomePage({super.key});

  @override
  State<DesktopHomePage> createState() => _DesktopHomePageState();
}

class _DesktopHomePageState extends State<DesktopHomePage> {
  @override
  Widget build(BuildContext context) {
     final SignInStateManager signInStateManager = Get.find();
  final AccountStateManager accountStateManager = Get.find();
     WidgetsBinding.instance.addPostFrameCallback((_) async{
       await accountStateManager.fetch();
    });
    return Scaffold(
      appBar: DesktopAppBar(),
      body: Center(
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.only(
                left:  MediaQuery.sizeOf(context).width/4.4,
                right:  MediaQuery.sizeOf(context).width/4.5
              ),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Hola, ${signInStateManager.userModel!.name} ${signInStateManager.userModel!.lastname}"),
                    ToCardsListPageButton(width: 200, height: 50)
                  ],
                ),
            ),
              AccountCardCarousel(
                width: MediaQuery.sizeOf(context).width/1.8
              ),
              TransactionListView(
                rightPadding: MediaQuery.sizeOf(context).width/4.8,
                leftPadding:  MediaQuery.sizeOf(context).width/4.8,
              )
          ],
        ),
      ),
    );
  }
}