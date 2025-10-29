import 'package:flutter/material.dart';
import 'package:nubepagos/features/user/presenation/widgets/Drawer/app_drawer.dart';
import 'package:nubepagos/widgets/app_bars/tablet_app_bar.dart';

import '../widgets/transfer_body.dart';

class TabletTransferPage extends StatefulWidget {
  const TabletTransferPage({super.key});

  @override
  State<TabletTransferPage> createState() => _TabletTransferPageState();
}

class _TabletTransferPageState extends State<TabletTransferPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: TabletAppBar(),
      body: TransferBody(leftPadding: MediaQuery.sizeOf(context).width/8.8, rightPadding: MediaQuery.sizeOf(context).width/8.8, contactsLeftPadding: MediaQuery.sizeOf(context).width/9.1, contactsRightPadding: MediaQuery.sizeOf(context).width/9.1),
    );
  }
}