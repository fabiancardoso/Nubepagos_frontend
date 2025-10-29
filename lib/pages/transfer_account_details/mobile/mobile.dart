import 'package:flutter/material.dart';
import 'package:nubepagos/pages/transfer_account_details/widget/account_details_view.dart';
import 'package:nubepagos/pages/transfer_account_details/widget/go_to_transfer_account_button.dart';




class MobileTransferAccountDetailsPage extends StatefulWidget {
  const MobileTransferAccountDetailsPage({super.key});

  @override
  State<MobileTransferAccountDetailsPage> createState() => _MobileTransferAccountDetailsPageState();
}

class _MobileTransferAccountDetailsPageState extends State<MobileTransferAccountDetailsPage> {
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
    appBar: AppBar(),
     body:  ListView(
          children: [
            AccountDetailsView(
              platfotm: "mobile",
              leftPadding: 0,
              rightPadding: 0,
            )
            
          ],
         ),
       
    floatingActionButton: GoToTransferAccountButton(
      width: MediaQuery.sizeOf(context).width/1.1618,
    ),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,  
    
    );
  }
}