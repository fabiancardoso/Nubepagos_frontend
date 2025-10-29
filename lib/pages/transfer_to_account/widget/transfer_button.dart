import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/states/states.dart';
import '../../../features/transaction/presentation/state_managers/fetch_account_state_manager.dart';
import '../../../features/transaction/presentation/state_managers/tansfer_state_manager/transfer_state_manager.dart';

class TransferButton extends StatefulWidget {
  const TransferButton({super.key,required this.width});
  final double width;
  @override
  State<TransferButton> createState() => _TransferButtonState();
}

class _TransferButtonState extends State<TransferButton> {
  @override
  Widget build(BuildContext context) {
    FetchAccountStateManager fetchAccountStateManager = Get.find();
    final TransferStateManager transferStateManager = Get.find();
    return SizedBox(
              width:widget.width,
              child: ElevatedButton(onPressed: ()async{
                transferStateManager.setRecipientAccountID(fetchAccountStateManager.accountUser!.accountID);
                await transferStateManager.sendMoney();
               
              }, child: Text("Transferir",
               style: GoogleFonts.montserrat(
                color: Colors.white
               ),
              )),
            );
  }
}