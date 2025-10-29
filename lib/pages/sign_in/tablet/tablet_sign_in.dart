import 'package:flutter/material.dart';

import '../widgets/sign_in_body.dart';

class TabletSignInPage extends StatefulWidget {
  const TabletSignInPage({super.key});

  @override
  State<TabletSignInPage> createState() => _TabletSignInPageState();
}

class _TabletSignInPageState extends State<TabletSignInPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.black,
      body: SignInBody(leftPadding: MediaQuery.sizeOf(context).width/4, rightPadding: MediaQuery.sizeOf(context).width/4)
    );
  }
}