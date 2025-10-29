import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../features/account/domain/entities/account.dart';
import '../../../features/contacts/presentation/state_managers/save_contact_state_manager.dart';
import '../../../features/transaction/presentation/state_managers/fetch_account_state_manager.dart';
import '../../transfer_to_account/transfer_to_account.dart';

class GoToTransferAccountButton extends StatefulWidget {
  const GoToTransferAccountButton({super.key,
   required this.width
  });
 final double width;
  @override
  State<GoToTransferAccountButton> createState() => _GoToTransferAccountButtonState();
}

class _GoToTransferAccountButtonState extends State<GoToTransferAccountButton> {
  @override
  Widget build(BuildContext context) {
     FetchAccountStateManager fetchAccountStateManager = Get.find();
    SaveContactStateManager saveContactStateManager = Get.find();
    return SizedBox(
        width: widget.width,
        child: ElevatedButton(onPressed: ()async{
          Navigator.push(context, MaterialPageRoute(builder: (context)=>TransferToAccountPage()));
          if(saveContactStateManager.isCheckedToSave){
            saveContactStateManager.setAccount(
              AccountBase(id: fetchAccountStateManager.accountUser!.accountID, cvu: fetchAccountStateManager.accountUser!.cvu, alias: fetchAccountStateManager.accountUser!.alias)
            );
            await saveContactStateManager.save();
          }
        }, child: Text("Confirmar",
         style: GoogleFonts.montserrat(
          color: Colors.white
         ),
        )),
      );
  }
}