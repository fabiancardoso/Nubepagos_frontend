import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/pages/main_page/desktop/desktop.dart';
import 'package:nubepagos/pages/main_page/mobile/mobile.dart';
import 'package:nubepagos/pages/main_page/widgets/buttons.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state.dart';
import '../sign_in/sign_in.dart';
import '../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopInitialPage();
    }  
    // if(screenWidth >= 600){
    //  return 
    // }
    return MobileInitialPage();
  }
}