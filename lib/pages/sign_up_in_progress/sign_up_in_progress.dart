import 'package:flutter/material.dart';
import 'package:nubepagos/pages/sign_up_in_progress/desktop/desktop.dart';
import 'package:nubepagos/pages/sign_up_in_progress/mobile/mobile.dart';
import 'package:nubepagos/pages/sign_up_in_progress/tablet/tablet.dart';

class SignUpInProgressPage extends StatefulWidget {
  const SignUpInProgressPage({super.key});

  @override
  State<SignUpInProgressPage> createState() => _SignUpInProgressPageState();
}

class _SignUpInProgressPageState extends State<SignUpInProgressPage> {
  @override
  Widget build(BuildContext context) {
     final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return SignUpInProgressDesktopPage();
    }  
    if(screenWidth >= 600){
     return SignUpInProgressTabletPage();
    }
    return SingUpInProgressMobilePage();
  
  }
}