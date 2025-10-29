import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/buttons.dart';

class DesktopInitialPage extends StatefulWidget {
  const DesktopInitialPage({super.key});

  @override
  State<DesktopInitialPage> createState() => _DesktopInitialPageState();
}

class _DesktopInitialPageState extends State<DesktopInitialPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          spacing: 50,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
            child: Center(
              child: Text("NUBEPAGOS",
               style: GoogleFonts.mPlus1(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 28
               ),
              ),),
              
          ),
           MainPageButtons(
            width: MediaQuery.sizeOf(context).width/3,
            onPressSignIn: (){
            Get.toNamed("/signin");
           }, onPressSignUp: (){
            Get.toNamed("/signup");
           })
          ],
        ),
      ),
    );
  }
}