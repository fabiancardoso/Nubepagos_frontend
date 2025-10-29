import 'package:flutter/material.dart';
import 'package:nubepagos/pages/transfer_account_details/widget/account_details_view.dart';
import 'package:nubepagos/pages/transfer_account_details/widget/go_to_transfer_account_button.dart';
import 'package:nubepagos/widgets/app_bars/desktop_app_bar.dart';

class DesktopTransferAccountDetailsPage extends StatefulWidget {
  const DesktopTransferAccountDetailsPage({super.key});

  @override
  State<DesktopTransferAccountDetailsPage> createState() => _DesktopTransferAccountDetailsPageState();
}

class _DesktopTransferAccountDetailsPageState extends State<DesktopTransferAccountDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesktopAppBar(),
      extendBodyBehindAppBar: true,
      body: Center(
        child: AccountDetailsView(
          platfotm: "Desktop",
          leftPadding: MediaQuery.sizeOf(context).width/3.8,
          rightPadding: MediaQuery.sizeOf(context).width/3.8,
          child: GoToTransferAccountButton(
            width: MediaQuery.sizeOf(context).width/2.1618,
          ),
        ),
      ),
    );
  }
}