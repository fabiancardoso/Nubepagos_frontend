import 'package:flutter/material.dart';

import 'desktop/desktop_sign_in.dart';
import 'mobile/mobile_sign_in.dart';
import 'tablet/tablet_sign_in.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopSignInPage();
    }  
    if(screenWidth >= 600){
     return TabletSignInPage();
    }
    return MobileSignInPage();  
  }
}