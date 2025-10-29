import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/pages/transfer/widgets/go_to_transfer_new_account_button.dart';
import 'package:nubepagos/pages/transfer/widgets/transfer_body.dart';
import 'package:nubepagos/widgets/app_bars/desktop_app_bar.dart';

import '../../../features/contacts/presentation/widgets/contacts_list/contacts_list_view.dart';

class DesktopTransferPage extends StatefulWidget {
  const DesktopTransferPage({super.key});

  @override
  State<DesktopTransferPage> createState() => _DesktopTransferPageState();
}

class _DesktopTransferPageState extends State<DesktopTransferPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesktopAppBar(),
      body: TransferBody(leftPadding: MediaQuery.sizeOf(context).width/4.8, rightPadding: MediaQuery.sizeOf(context).width/4.8, contactsLeftPadding: MediaQuery.sizeOf(context).width/5.1, contactsRightPadding: MediaQuery.sizeOf(context).width/5.1)
    );
  }
}