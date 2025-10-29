import 'package:flutter/material.dart';
import 'package:nubepagos/pages/profile/widget/profile_view.dart';
import 'package:nubepagos/widgets/app_bars/desktop_app_bar.dart';

class DesktopProfilePage extends StatefulWidget {
  const DesktopProfilePage({super.key});

  @override
  State<DesktopProfilePage> createState() => _DesktopProfilePageState();
}

class _DesktopProfilePageState extends State<DesktopProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesktopAppBar(),
      body: ProfileView(platform: "Desktop",leftPadding: MediaQuery.sizeOf(context).width/3.8, rightPadding: MediaQuery.sizeOf(context).width/3.8,buttonsWidth: MediaQuery.sizeOf(context).width/3.1618,),
    );
  }
}