import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../features/user/presenation/state_managers/sign_in/sign_in_state.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import '../widgets/buttons.dart';

class MobileInitialPage extends StatefulWidget {
  const MobileInitialPage({super.key});

  @override
  State<MobileInitialPage> createState() => _MobileInitialPageState();
}

class _MobileInitialPageState extends State<MobileInitialPage> {
  @override
  Widget build(BuildContext context) {
    final SignInStateManager signInStateManager = Get.find();
    return GetBuilder<SignInStateManager>(
      init: signInStateManager,
      builder: (_) {
        if(signInStateManager.state is SignInLoadingState){
          return Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: CircularProgressIndicator(
                color: Colors.indigoAccent,
              ),
            ),
          );
        }
        return Scaffold(
          backgroundColor: Colors.black,
          body: SizedBox(
            child: Center(
              child: Text("NUBEPAGOS",
               style: GoogleFonts.mPlus1(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 28
               ),
              ),),
          ),
          persistentFooterAlignment: AlignmentDirectional.bottomCenter,
         persistentFooterButtons: [
           MainPageButtons(
            width: MediaQuery.sizeOf(context).width,
            onPressSignIn: (){
            Get.toNamed("/signin");
           }, onPressSignUp: (){
            Get.toNamed("/signup");
           })
         ],
        );
      }
    );
  }
}