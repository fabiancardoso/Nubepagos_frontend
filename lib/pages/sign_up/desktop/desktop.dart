import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/app_routes.dart';

class DesktopSignUpPage extends StatefulWidget {
  const DesktopSignUpPage({super.key});

  @override
  State<DesktopSignUpPage> createState() => _DesktopSignUpPageState();
}

class _DesktopSignUpPageState extends State<DesktopSignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          spacing: 50,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("NUBEPAGOS",
                          style: GoogleFonts.mPlus1(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 28
                       ),
                          ),
                   
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                           SizedBox(
                            width: MediaQuery.sizeOf(context).width /3.1618,
                             child: ElevatedButton(onPressed: (){
                              Get.toNamed(Routes.SIGNUPWITHGOOGLE);
                             }, 
                             style: ElevatedButton.styleFrom(
                               backgroundColor: Colors.indigoAccent
                             )
                             ,child: Text("Sign up with Google",
                              style: GoogleFonts.montserrat(color: Colors.white),
                             )),
                           ),
                           SizedBox(
                            width: MediaQuery.sizeOf(context).width /3.1618,
                             child: ElevatedButton(onPressed: (){
                              Get.toNamed(Routes.SIGNUPWITHEMAIL);
                             }, 
                             style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                                side: BorderSide(
                                  color: Colors.indigoAccent,
                                                   
                                )
                             )
                             ,child: Text("Sign up with Email",
                               style: GoogleFonts.montserrat(color: Colors.indigoAccent),
                             )),
                           )
                          ],
                        ),
          ],
        ),
      ),
    );
  }
}