import 'package:flutter/material.dart';

import '../widgets/sign_up_body.dart';

class TabletSignUpPage extends StatefulWidget {
  const TabletSignUpPage({super.key});

  @override
  State<TabletSignUpPage> createState() => _TabletSignUpPageState();
}

class _TabletSignUpPageState extends State<TabletSignUpPage> {
  @override
  Widget build(BuildContext context) {
      final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.black,
      body: SignUpBody(width: width, height: height,leftPadding: width/4.8,rightPadding: width/4.8)
    );
  }
}