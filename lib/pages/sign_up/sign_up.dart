import 'package:flutter/material.dart';

import 'desktop/desktop.dart';
import 'mobile/mobile.dart';
import 'tablet/tablet.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
   final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopSignUpPage();
    }  
    if(screenWidth >= 600){
     return TabletSignUpPage();
    }
    return MobileSignUpPage();  
  }
}