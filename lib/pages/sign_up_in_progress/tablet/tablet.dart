import 'package:flutter/material.dart';

import '../widgets/sign_up_in_progress_view.dart';

class SignUpInProgressTabletPage extends StatefulWidget {
  const SignUpInProgressTabletPage({super.key});

  @override
  State<SignUpInProgressTabletPage> createState() => _SignUpInProgressTabletPageState();
}

class _SignUpInProgressTabletPageState extends State<SignUpInProgressTabletPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SignUpInProgressView(leftPadding: MediaQuery.sizeOf(context).width/3.8, rightPadding: MediaQuery.sizeOf(context).width/3.8),
    );
  }
}