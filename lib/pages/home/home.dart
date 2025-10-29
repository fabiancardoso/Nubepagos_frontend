import 'package:flutter/material.dart';
import 'desktop/desktop.dart';
import 'mobile/mobile.dart';
import 'tablet/tablet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    
    final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopHomePage();
    }  
    if(screenWidth >= 600){
     return TabletHomePage();
    }
    return MobileHomePage();  
  }
}