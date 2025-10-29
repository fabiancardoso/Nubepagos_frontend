import 'package:flutter/material.dart';
import 'package:nubepagos/pages/transfer_to_new_account/widget/transfer_to_new_account.dart';
import 'package:nubepagos/pages/transfer_to_new_account/widget/validate_identifier_button.dart';

class MobileTransferToNewAccountPage extends StatefulWidget {
  const MobileTransferToNewAccountPage({super.key});

  @override
  State<MobileTransferToNewAccountPage> createState() => _MobileTransferToNewAccountPageState();
}

class _MobileTransferToNewAccountPageState extends State<MobileTransferToNewAccountPage> {

  @override
  Widget build(BuildContext context) {
  

    return Scaffold(
      appBar: AppBar(),
      body: TransferToNewAccountWidget(
        leftPadding: 0,
        rightPadding: 0,
        topPadding: 0,
      ),
      persistentFooterAlignment: AlignmentDirectional.center,
      persistentFooterButtons: [
        ValidateIdentifierButton(width: MediaQuery.sizeOf(context).width/1.012)
      ],
    );
  }
}