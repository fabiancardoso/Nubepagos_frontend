import 'package:flutter/material.dart';
import 'package:nubepagos/pages/notifications/desktop/desktop.dart';
import 'package:nubepagos/pages/notifications/mobile/mobile.dart';
import 'package:nubepagos/pages/notifications/tablet/tablet.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    if(screenWidth >= 900){
      return NotificationsDesktopPage();
    }  
    if(screenWidth >= 600){
     return NotificationsTabletPage();
    }
    return NotificationsMobilePage();
  }
}