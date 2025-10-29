import 'package:flutter/material.dart';
import 'package:nubepagos/features/user/presenation/widgets/Drawer/app_drawer.dart';
import 'package:nubepagos/widgets/app_bars/tablet_app_bar.dart';

import '../../../features/notifications/presentation/widgets/notifications_list/notifications_list_view.dart';

class NotificationsTabletPage extends StatefulWidget {
  const NotificationsTabletPage({super.key});

  @override
  State<NotificationsTabletPage> createState() => _NotificationsTabletPageState();
}

class _NotificationsTabletPageState extends State<NotificationsTabletPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: TabletAppBar(),
      body: NotificationsListView(
        leftPadding: 0,
        rightPadding: 0,
      ),
    );
  }
}