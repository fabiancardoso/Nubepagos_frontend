import 'package:flutter/material.dart';
import 'package:nubepagos/features/user/presenation/widgets/Drawer/app_drawer.dart';
import 'package:nubepagos/widgets/app_bars/tablet_app_bar.dart';

import '../widget/account_details_view.dart';
import '../widget/go_to_transfer_account_button.dart';

class TabletTransferAccountDetailsPage extends StatefulWidget {
  const TabletTransferAccountDetailsPage({super.key});

  @override
  State<TabletTransferAccountDetailsPage> createState() => _TabletTransferAccountDetailsPageState();
}

class _TabletTransferAccountDetailsPageState extends State<TabletTransferAccountDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: TabletAppBar(),
     body:  Center(
      child:  AccountDetailsView(
              platfotm: "tablet",
             leftPadding: MediaQuery.sizeOf(context).width/5.8,
             rightPadding: MediaQuery.sizeOf(context).width/5.8,
              child: GoToTransferAccountButton(
      width: MediaQuery.sizeOf(context).width/1.1618,
    ),
            ),
     )
    
    
    );
  }
}