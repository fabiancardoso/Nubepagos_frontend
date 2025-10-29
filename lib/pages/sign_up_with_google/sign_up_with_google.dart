import 'package:flutter/material.dart';
import 'package:nubepagos/pages/sign_up_with_google/desktop/desktop.dart';
import 'package:nubepagos/pages/sign_up_with_google/mobile/mobile.dart';
import 'package:nubepagos/pages/sign_up_with_google/tablet/tablet.dart';

class SignUpWithGooglePage extends StatefulWidget {
  const SignUpWithGooglePage({super.key});

  @override
  State<SignUpWithGooglePage> createState() => _SignUpWithGooglePageState();
}

class _SignUpWithGooglePageState extends State<SignUpWithGooglePage> {
  @override
  Widget build(BuildContext context) {
     final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopSignUpWithGooglePage();
    }  
    if(screenWidth >= 600){
     return TabletSignupWithGooglePage();
    }
    return MobileSignUpWithGooglePage(); 
  }
}