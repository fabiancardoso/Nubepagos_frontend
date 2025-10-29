import 'package:flutter/material.dart';
import 'package:nubepagos/features/user/presenation/widgets/Drawer/app_drawer.dart';
import 'package:nubepagos/widgets/app_bars/tablet_app_bar.dart';

import '../widget/transfer_button.dart';
import '../widget/transfer_to_account_view.dart';

class TabletTransferToAccountPage extends StatefulWidget {
  const TabletTransferToAccountPage({super.key});

  @override
  State<TabletTransferToAccountPage> createState() => _TabletTransferToAccountPageState();
}

class _TabletTransferToAccountPageState extends State<TabletTransferToAccountPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: TabletAppBar(),
      body: TransferToAccountView(leftPadding:  MediaQuery.sizeOf(context).width/3.8,
       rightPadding:  MediaQuery.sizeOf(context).width/3.8,
       platform: "tablet",
       child: TransferButton(width:  MediaQuery.sizeOf(context).width/3.1618),
      
      ),
    );
  }
}