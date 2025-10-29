import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_up/sign_up_state.dart';
import 'package:nubepagos/pages/sign_up/widgets/sign_up_body.dart';
import 'package:nubepagos/widgets/LineText/LineText.dart';

import '../../../features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart';

class MobileSignUpPage extends StatefulWidget {
  const MobileSignUpPage({super.key});

  @override
  State<MobileSignUpPage> createState() => _MobileSignUpPageState();
}

class _MobileSignUpPageState extends State<MobileSignUpPage> {
 
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.black,
      body: SignUpBody(width: width, height: height,leftPadding: 0,rightPadding: 0)
    );
  }
}