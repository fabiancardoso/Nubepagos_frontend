import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart';
import 'package:nubepagos/pages/sign_in/widgets/sign_in_body.dart';

import '../../../widgets/LineText/LineText.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class MobileSignInPage extends StatefulWidget {
  const MobileSignInPage({super.key});

  @override
  State<MobileSignInPage> createState() => _MobileSignInPageState();
}

class _MobileSignInPageState extends State<MobileSignInPage> {
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final SignInStateManager signInStateManager = Get.find();
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.black,
      body: SignInBody(leftPadding: 0, rightPadding: 0)

    );
  }
}