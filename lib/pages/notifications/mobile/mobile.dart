import 'package:flutter/material.dart';
import 'package:nubepagos/features/notifications/presentation/widgets/notifications_list/notifications_list_view.dart';
import 'package:nubepagos/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';

class NotificationsMobilePage extends StatefulWidget {
  const NotificationsMobilePage({super.key});

  @override
  State<NotificationsMobilePage> createState() => _NotificationsMobilePageState();
}

class _NotificationsMobilePageState extends State<NotificationsMobilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notificaciones"),
        centerTitle: true,
      ),
      body: NotificationsListView(
        leftPadding: 0,
        rightPadding: 0,
      ),
      bottomNavigationBar: AppBottomNavigationBar(),
    );
  }
}