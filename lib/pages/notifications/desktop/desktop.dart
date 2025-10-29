import 'package:flutter/material.dart';
import 'package:nubepagos/features/notifications/presentation/widgets/notifications_list/notifications_list_view.dart';
import 'package:nubepagos/widgets/app_bars/desktop_app_bar.dart';

class NotificationsDesktopPage extends StatefulWidget {
  const NotificationsDesktopPage({super.key});

  @override
  State<NotificationsDesktopPage> createState() => _NotificationsDesktopPageState();
}

class _NotificationsDesktopPageState extends State<NotificationsDesktopPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesktopAppBar(),
      body: NotificationsListView(leftPadding: MediaQuery.sizeOf(context).width/5.8, rightPadding: MediaQuery.sizeOf(context).width/5.8),
    );
  }
}