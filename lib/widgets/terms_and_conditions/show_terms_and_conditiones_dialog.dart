import 'package:flutter/material.dart';
import 'package:nubepagos/widgets/terms_and_conditions/terms_and_conditiones.dart';



ShowTermsAndConditionesDialog(BuildContext context){

  showDialog(context: context, builder: (context){
  
   return Padding(
     padding:  EdgeInsets.all(5.0),
     child: AlertDialog(
      icon: Icon(Icons.handshake,
       color: Colors.indigoAccent,
      ),
      backgroundColor: const Color.fromARGB(255, 37, 38, 56),
       content: TermsAndConditionsView(),
     ),
   );
  });
}

