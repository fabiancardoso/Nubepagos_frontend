import 'package:flutter/material.dart';
import 'package:nubepagos/features/user/presenation/widgets/Drawer/app_drawer.dart';
import 'package:nubepagos/widgets/app_bars/tablet_app_bar.dart';

import '../widget/transfer_to_new_account.dart';
import '../widget/validate_identifier_button.dart';

class TabletTransferToNewPage extends StatefulWidget {
  const TabletTransferToNewPage({super.key});

  @override
  State<TabletTransferToNewPage> createState() => _TabletTransferToNewPageState();
}

class _TabletTransferToNewPageState extends State<TabletTransferToNewPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: TabletAppBar(),
      body: TransferToNewAccountWidget(
        leftPadding: MediaQuery.sizeOf(context).width/3.8,
        rightPadding: MediaQuery.sizeOf(context).width/3.8,
        topPadding: MediaQuery.sizeOf(context).height/3.5,
        buttonChild: ValidateIdentifierButton(width: MediaQuery.sizeOf(context).width/1.012),
      ),
    );
  }
}