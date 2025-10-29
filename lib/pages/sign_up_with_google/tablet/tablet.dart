import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../widgets/sign_up_with_google_widget.dart';

class TabletSignupWithGooglePage extends StatefulWidget {
  const TabletSignupWithGooglePage({super.key});

  @override
  State<TabletSignupWithGooglePage> createState() => _TabletSignupWithGooglePageState();
}

class _TabletSignupWithGooglePageState extends State<TabletSignupWithGooglePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
      body: ListView(
        children: [
          Gap(MediaQuery.sizeOf(context).height/4.5),
          SignUpWithGoogleWidget(width: MediaQuery.sizeOf(context).width/2.8)
        ],
      ),
    );
  }
}