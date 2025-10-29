import 'package:flutter/material.dart';
import 'package:nubepagos/pages/transfer/desktop/desktop.dart';
import 'package:nubepagos/pages/transfer/mobile/mobile.dart';
import 'package:nubepagos/pages/transfer/tablet/tablet.dart';

class TransferPage extends StatefulWidget {
  const TransferPage({super.key});

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopTransferPage();
    }  
    if(screenWidth >= 635){
     return TabletTransferPage();
    }
    return MobileTransferPage();
  }
}