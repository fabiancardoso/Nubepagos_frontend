import 'package:flutter/material.dart';
import 'package:nubepagos/pages/transfer_to_new_account/widget/validate_identifier_button.dart';
import 'package:nubepagos/widgets/app_bars/desktop_app_bar.dart';

import '../widget/transfer_to_new_account.dart';

class DesktopTransferToNewAccountPage extends StatefulWidget {
  const DesktopTransferToNewAccountPage({super.key});

  @override
  State<DesktopTransferToNewAccountPage> createState() => _DesktopTransferToNewAccountPageState();
}

class _DesktopTransferToNewAccountPageState extends State<DesktopTransferToNewAccountPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesktopAppBar(),
      body: Center(
        child: TransferToNewAccountWidget(
          leftPadding: MediaQuery.sizeOf(context).width/3,
          rightPadding: MediaQuery.sizeOf(context).width/3,
          topPadding: 180,
          buttonChild:  ValidateIdentifierButton(width: MediaQuery.sizeOf(context).width/2.8,),
        ),
      ),
    );
  }
}