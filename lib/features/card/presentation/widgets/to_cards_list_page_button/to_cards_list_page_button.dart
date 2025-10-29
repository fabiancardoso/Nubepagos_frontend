
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/app_routes.dart';

import '../../state_managers/card_state_manager.dart';

class ToCardsListPageButton extends StatefulWidget {
  const ToCardsListPageButton({super.key,
   required this.width,
   required this.height
  });
  final double width;
  final double height;
  @override
  State<ToCardsListPageButton> createState() => _ToCardsListPageButtonState();
}

class _ToCardsListPageButtonState extends State<ToCardsListPageButton> {
  @override
  Widget build(BuildContext context) {
    final CardStateManager cardStateManager = Get.find();
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Card(
        
        child: ListTile(onTap: ()async{
          Get.toNamed(Routes.PAYMENTCARDS);
          await cardStateManager.fetchAll();
          
        }, 
         leading: Icon(Icons.credit_card_sharp,
          color: Colors.indigoAccent
         )
        ,title: Text("Mis tarjetas",
         style: GoogleFonts.montserrat(
          
         ),
        )),
      ));
  }
}