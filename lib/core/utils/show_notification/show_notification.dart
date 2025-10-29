

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/features/notifications/domain/entities/push_message.dart';

void showNotification(PushMessage pushMessage){
    
    Get.snackbar("Notification",pushMessage.title!,
        titleText: Text(pushMessage.title!,
         style: GoogleFonts.montserrat(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.bold
         ),
        ),
        messageText: Text(pushMessage.body!,
         style: GoogleFonts.montserrat(
          color: Colors.white
         ),
         
        ),
         duration: const Duration(seconds: 20),
         backgroundColor: const Color.fromARGB(255, 37, 38, 56),
        
        );

      
  
}