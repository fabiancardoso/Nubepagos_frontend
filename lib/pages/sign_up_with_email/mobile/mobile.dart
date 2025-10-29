import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/pages/sign_up_with_email/widgets/buttons.dart';
import 'package:nubepagos/pages/sign_up_with_email/widgets/form.dart';
import 'package:nubepagos/pages/sign_up_with_email/widgets/sign_up_with_email_body.dart';

import '../../../app_routes.dart';
import '../../../widgets/LineText/LineText.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import '../../../features/user/presenation/state_managers/sign_up/sign_up_state.dart';
import '../../../features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart';

class MobileSignUpWithEmailPage extends StatefulWidget {
  const MobileSignUpWithEmailPage({super.key});

  @override
  State<MobileSignUpWithEmailPage> createState() => _MobileSignUpWithEmailPageState();
}

class _MobileSignUpWithEmailPageState extends State<MobileSignUpWithEmailPage> {
  @override
  Widget build(BuildContext context) {
    final SignUpStateManager signUpStateManager = Get.find();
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
      backgroundColor: Colors.black,
      body: SignUpWithEmailBody(leftPadding: 0, rightPadding: 0)
    );
  }
}


Future<DateTime?> pickDate(BuildContext context)async{
  final DateTime today = DateTime.now();
  return await showDatePicker(context: context,initialDate: DateTime(today.year-16,today.month,today.day) ,firstDate: DateTime(today.year-100), lastDate: DateTime(today.year-16,today.month,today.day),
   cancelText: "Cancelar",
   confirmText: "Aceptar",
   locale: const Locale('es','ES')
  ); 

}