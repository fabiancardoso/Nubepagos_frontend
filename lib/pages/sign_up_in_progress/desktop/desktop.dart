import 'package:flutter/material.dart';

import '../widgets/sign_up_in_progress_view.dart';

class SignUpInProgressDesktopPage extends StatefulWidget {
  const SignUpInProgressDesktopPage({super.key});

  @override
  State<SignUpInProgressDesktopPage> createState() => _SignUpInProgressDesktopPageState();
}

class _SignUpInProgressDesktopPageState extends State<SignUpInProgressDesktopPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SignUpInProgressView(leftPadding: MediaQuery.sizeOf(context).width/4.8, rightPadding: MediaQuery.sizeOf(context).width/4.8),
    );
  }
}