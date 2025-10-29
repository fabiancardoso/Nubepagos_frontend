import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../app_routes.dart';

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key,required this.width, required this.height,required this.leftPadding,required this.rightPadding});
  final double width;
  final double height;
  final double leftPadding;
  final double rightPadding;
  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: widget.width,
        height: widget.height,
        child: Stack(
              children: [
                Positioned(
                  width: widget.width,
                  //bottom: height/6,
                  top: widget.height/2.5,
                 // height: height,
                  child: Center(
                    child: Text("NUBEPAGOS",
                        style: GoogleFonts.mPlus1(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 28
                     ),
                        ),
                  ),
                ),
                    Positioned(
                      width: widget.width,
                      //height: height,
                      bottom: 20,
                      child: Padding(
                        padding: EdgeInsets.only(left: widget.leftPadding,right: widget.rightPadding),
                        child: Column(
                         
                          children: [
                           SizedBox(
                            width: widget.width/1.1618,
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
                            width: widget.width/1.1618,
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
                      ),
                    )
              ]),
      );
  }
}