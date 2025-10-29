import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class GoToTransferNewAccountButton extends StatefulWidget {
  const GoToTransferNewAccountButton({super.key,
   required this.width
  });
  final double width;
  @override
  State<GoToTransferNewAccountButton> createState() => _GoToTransferNewAccountButtonState();
}

class _GoToTransferNewAccountButtonState extends State<GoToTransferNewAccountButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
          width: widget.width,
           child: ElevatedButton.icon(onPressed: (){
                Get.toNamed("/transfer/new-account");
              }, 
              icon: Icon(Icons.add,
               color: Colors.white,
              ),
              label: Text("Transferir a una cuenta nueva",
               style: GoogleFonts.montserrat(
                color: Colors.white
               ),
              )),
         );
  }
}