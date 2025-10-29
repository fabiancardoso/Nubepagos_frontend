import 'package:flutter/material.dart';
import 'package:nubepagos/pages/transfer_to_account/desktop/desktop.dart';
import 'package:nubepagos/pages/transfer_to_account/mobile/mobile.dart';
import 'package:nubepagos/pages/transfer_to_account/tablet/tablet.dart';

class TransferToAccountPage extends StatefulWidget {
  const TransferToAccountPage({super.key});

  @override
  State<TransferToAccountPage> createState() => _TransferToAccountPageState();
}

class _TransferToAccountPageState extends State<TransferToAccountPage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopTransferToAccountPage();
    }  
    if(screenWidth >= 600){
     return TabletTransferToAccountPage();
    }
    return MobileTransferToAccountPage();
  }
}