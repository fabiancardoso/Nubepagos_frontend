import 'package:flutter/material.dart';

import '../../../features/user/presenation/widgets/Drawer/app_drawer.dart';
import '../../../widgets/app_bars/tablet_app_bar.dart';
import '../widget/profile_view.dart';

class TabletProfilePage extends StatefulWidget {
  const TabletProfilePage({super.key});

  @override
  State<TabletProfilePage> createState() => _TabletProfilePageState();
}

class _TabletProfilePageState extends State<TabletProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: TabletAppBar(),
      body: ProfileView(platform: "tablet",leftPadding: MediaQuery.sizeOf(context).width/5, rightPadding: MediaQuery.sizeOf(context).width/5,buttonsWidth: MediaQuery.sizeOf(context).width/1.1618),
    );
  }
}