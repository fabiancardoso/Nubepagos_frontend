import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/sign_up_with_email_body.dart';

class TabletSignUpWithEmailPage extends StatefulWidget {
  const TabletSignUpWithEmailPage({super.key});

  @override
  State<TabletSignUpWithEmailPage> createState() => _TabletSignUpWithEmailPageState();
}

class _TabletSignUpWithEmailPageState extends State<TabletSignUpWithEmailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:  Text("NUBEPAGOS",
                  style: GoogleFonts.mPlus1(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 28
               ),
                  ),
      ),
      body: SignUpWithEmailBody(leftPadding: MediaQuery.sizeOf(context).width/4, rightPadding: MediaQuery.sizeOf(context).width/4),
    );
  }
}