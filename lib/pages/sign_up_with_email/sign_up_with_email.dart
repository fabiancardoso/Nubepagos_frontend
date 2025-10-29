import 'package:flutter/material.dart';

import 'desktop/desktop.dart';
import 'mobile/mobile.dart';
import 'tablet/tablet.dart';

class SignUpWithEmailPage extends StatefulWidget {
  const SignUpWithEmailPage({super.key});

  @override
  State<SignUpWithEmailPage> createState() => _SignUpWithEmailPageState();
}

class _SignUpWithEmailPageState extends State<SignUpWithEmailPage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopSignUpWithEmailPage();
    }  
    if(screenWidth >= 600){
     return TabletSignUpWithEmailPage();
    }
    return MobileSignUpWithEmailPage();  
  }
}