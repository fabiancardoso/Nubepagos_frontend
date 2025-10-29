import 'package:flutter/material.dart';
import 'package:nubepagos/pages/transfer_account_details/desktop/desktop.dart';
import 'package:nubepagos/pages/transfer_account_details/mobile/mobile.dart';
import 'package:nubepagos/pages/transfer_account_details/tablet/tablet.dart';

class TransferAccountDetailsPage extends StatefulWidget {
  const TransferAccountDetailsPage({super.key});

  @override
  State<TransferAccountDetailsPage> createState() => _TransferAccountDetailsPageState();
}

class _TransferAccountDetailsPageState extends State<TransferAccountDetailsPage> {
  @override
  Widget build(BuildContext context) {
     final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopTransferAccountDetailsPage();
    }  
    if(screenWidth >= 600){
     return TabletTransferAccountDetailsPage();
    }
    return MobileTransferAccountDetailsPage();
  }
}