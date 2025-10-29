import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/features/account/presentation/widgets/account_card/account_card_carousel.dart';
import 'package:nubepagos/features/card/presentation/widgets/to_cards_list_page_button/to_cards_list_page_button.dart';
import 'package:nubepagos/features/notifications/presentation/widgets/notifications_badge/notifications_badge.dart';
import 'package:nubepagos/features/transaction/presentation/widgets/transaction_list_view.dart';
import 'package:nubepagos/features/user/presenation/widgets/Drawer/app_drawer.dart';
import 'package:nubepagos/widgets/app_brand/app_brand.dart';
import 'package:nubepagos/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';

import '../../../features/account/presentation/state_managers/account_state_manager.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class MobileHomePage extends StatefulWidget {
  const MobileHomePage({super.key});

  @override
  State<MobileHomePage> createState() => _MobileHomePageState();
}

class _MobileHomePageState extends State<MobileHomePage> {

 
  @override
  Widget build(BuildContext context) {
      final SignInStateManager signInStateManager = Get.find();
  final AccountStateManager accountStateManager = Get.find();
     WidgetsBinding.instance.addPostFrameCallback((_) async{
       await accountStateManager.fetch();
    });
    return Scaffold(
      
      appBar: AppBar(
        leading: Icon(null),
        centerTitle: true,
        title: AppBrand(
          fontSize: 21,
          color: Colors.white,
        ),
        
      ),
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
      bottomNavigationBar:  AppBottomNavigationBar(),
    );
  }
}