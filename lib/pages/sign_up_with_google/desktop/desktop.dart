import 'package:flutter/material.dart';
import 'package:nubepagos/pages/sign_up_with_google/widgets/sign_up_with_google_widget.dart';

class DesktopSignUpWithGooglePage extends StatefulWidget {
  const DesktopSignUpWithGooglePage({super.key});

  @override
  State<DesktopSignUpWithGooglePage> createState() => _DesktopSignUpWithGooglePageState();
}

class _DesktopSignUpWithGooglePageState extends State<DesktopSignUpWithGooglePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SignUpWithGoogleWidget(width: MediaQuery.sizeOf(context).width/3.1618),
      ) ,
    );
  }
}