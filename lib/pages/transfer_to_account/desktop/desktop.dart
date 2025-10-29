import 'package:flutter/material.dart';
import 'package:nubepagos/pages/transfer_to_account/widget/transfer_button.dart';
import 'package:nubepagos/pages/transfer_to_account/widget/transfer_to_account_view.dart';
import 'package:nubepagos/widgets/app_bars/desktop_app_bar.dart';

class DesktopTransferToAccountPage extends StatefulWidget {
  const DesktopTransferToAccountPage({super.key});

  @override
  State<DesktopTransferToAccountPage> createState() => _DesktopTransferToAccountPageState();
}

class _DesktopTransferToAccountPageState extends State<DesktopTransferToAccountPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesktopAppBar(),
      body: TransferToAccountView(leftPadding:  MediaQuery.sizeOf(context).width/3.8,
       rightPadding:  MediaQuery.sizeOf(context).width/3.8,
       platform: "Desktop",
       child: TransferButton(width:  MediaQuery.sizeOf(context).width/3.1618),
      
      ),
    );
  }
}