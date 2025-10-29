import 'package:flutter/material.dart';
import 'package:nubepagos/pages/transfer_to_new_account/desktop/desktop.dart';
import 'package:nubepagos/pages/transfer_to_new_account/mobile/mobile.dart';
import 'package:nubepagos/pages/transfer_to_new_account/tablet/tablet.dart';

class TransferToNewAccountPage extends StatefulWidget {
  const TransferToNewAccountPage({super.key});

  @override
  State<TransferToNewAccountPage> createState() => _TransferToNewAccountPageState();
}

class _TransferToNewAccountPageState extends State<TransferToNewAccountPage> {
  @override
  Widget build(BuildContext context) {
        final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopTransferToNewAccountPage();
    }  
    if(screenWidth >= 600){
     return TabletTransferToNewPage();
    }
    return MobileTransferToNewAccountPage();
  }
}