import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/features/account/presentation/state_managers/account_state_manager.dart';
import 'package:nubepagos/features/account/presentation/widgets/account_card/account_card.dart';
import 'package:nubepagos/features/account/presentation/widgets/account_card/alias_and_cvu_sheet.dart';

import '../../../../contacts/presentation/state_managers/fetch_contacts_state_manager.dart';
import '../../../../transaction/presentation/state_managers/tansfer_state_manager/transfer_state_manager.dart';

class AccountCardCarousel extends StatefulWidget {
  const AccountCardCarousel({super.key,
   required this.width
  });
  final double width;
  @override
  State<AccountCardCarousel> createState() => _AccountCardCarouselState();
}

class _AccountCardCarouselState extends State<AccountCardCarousel> {
  @override void initState() {
    
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final AccountStateManager accountStateManager = Get.find();
    FetchContactsStateManager fetchContactsStateManager = Get.find();
    final TransferStateManager transferStateManager = Get.find();
    return GetBuilder<AccountStateManager>(
      init: accountStateManager,
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: accountStateManager.accounts.map((account){
          return AccountCard(account: account,
          width: widget.width,
           onPressTransfer: ()async{
            transferStateManager.setOriginAccountID(account.id);
            Get.toNamed('/transfer');
            transferStateManager.setOriginAccount(account);
            await fetchContactsStateManager.fetchAll();
           },
           onPressAliasAndCvu: (){
              showModalBottomSheet(context: context, 
              useSafeArea: true,
              showDragHandle: true
              ,builder: (context)=>AliasAndCbuSheet(alias: account.alias, cvu: account.cvu));
           },
          );
        }).toList()
        );
      }
    );
  }
}