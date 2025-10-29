import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../error/failures.dart';

void reportFailure(Failure failure){
  
    Get.snackbar("",failure.message,
          backgroundColor: const Color.fromARGB(255, 37, 38, 56),
        // titleText: Text("Error!",
        //  style: GoogleFonts.montserrat(
        //   color: Colors.redAccent
        //  ),
        // ),
        messageText: Text(failure.message,
         style: GoogleFonts.montserrat(
          color: Colors.redAccent
         ),
         
        ),
         duration: const Duration(seconds: 15)
        );
  
}