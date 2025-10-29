import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../features/transaction/presentation/state_managers/tansfer_state_manager/transfer_state_manager.dart';
import '../../../widgets/state_manager/bottom_navigation_bar_state_manager.dart';

class GoToHomeButton extends StatefulWidget {
  const GoToHomeButton({super.key,required this.width});
  final double width;
  @override
  State<GoToHomeButton> createState() => _GoToHomeButtonState();
}

class _GoToHomeButtonState extends State<GoToHomeButton> {
  @override
  Widget build(BuildContext context) {
    final TransferStateManager transferStateManager = Get.find();
    final NavigationBarStateManager navigationBarStateManager = Get.find();
    return SizedBox(
              width: widget.width,
              child: ElevatedButton(onPressed: ()async{
                navigationBarStateManager.goToHomePage();
                transferStateManager.changeToInitialState();
              }, child: Text("Ir a inicio",
                style: GoogleFonts.montserrat(
                color: Colors.white
               ),
              )),
            );
  }
}