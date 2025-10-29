import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/features/user/data/data_sources/delete_account_data_source.dart';
import 'package:nubepagos/features/user/data/repositories/delete_account_repository.dart';
import 'package:nubepagos/features/user/domain/use_cases/delete_account_use_case.dart';
import 'package:nubepagos/features/user/presenation/state_managers/delete_account/delete_account_state_manager.dart';

import 'desktop/desktop.dart';
import 'mobile/mobile.dart';
import 'tablet/tablet.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    
    final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return DesktopProfilePage();
    }  
    if(screenWidth >= 600){
     return TabletProfilePage();
    }
    return MobileProfilePage();  
  }
}