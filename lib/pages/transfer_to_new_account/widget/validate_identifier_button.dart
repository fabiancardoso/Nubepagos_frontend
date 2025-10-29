

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/states/states.dart';
import '../../../features/transaction/presentation/state_managers/fetch_account_state_manager.dart';
import '../../transfer_account_details/transfer_account_details.dart';

class ValidateIdentifierButton extends StatefulWidget {
  const ValidateIdentifierButton({super.key,
   required this.width
  });
  final double width;
  @override
  State<ValidateIdentifierButton> createState() => _ValidateIdentifierButtonState();
}

class _ValidateIdentifierButtonState extends State<ValidateIdentifierButton> {
  @override
  Widget build(BuildContext context) {
    final FetchAccountStateManager fetchAccountStateManager = Get.find();
    return SizedBox(
          width: widget.width,
          child: ElevatedButton(onPressed: ()async{
            Navigator.push(context, MaterialPageRoute(builder: (context)=>TransferAccountDetailsPage()));
            await fetchAccountStateManager.fetchByIdentifier();
           
            
          }, child: Text("Validar",
           style: GoogleFonts.montserrat(
            color: Colors.white
           ),
          )),
        );
  }
}