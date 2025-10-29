import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/pages/sign_up_with_email/widgets/form.dart';

import '../../../features/user/presenation/state_managers/sign_up/sign_up_state.dart';
import '../../../features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart';
import '../../../widgets/terms_and_conditions/show_terms_and_conditiones_dialog.dart';
import 'buttons.dart';

class SignUpWithEmailBody extends StatefulWidget {
  const SignUpWithEmailBody({super.key,
   required this.leftPadding,
   required this.rightPadding
  });
  final double leftPadding;
  final double rightPadding;
  @override
  State<SignUpWithEmailBody> createState() => _SignUpWithEmailBodyState();
}

class _SignUpWithEmailBodyState extends State<SignUpWithEmailBody> {
  bool isReadTermsAndConditions = false;
  @override
  Widget build(BuildContext context) {
    final SignUpStateManager signUpStateManager = Get.find();
    return GetBuilder<SignUpStateManager>(
        init: signUpStateManager,
        builder: (_) {
          if(signUpStateManager.state is SignUpLoadingState){
            return Center(
              child: CircularProgressIndicator(
                color: Colors.indigoAccent,
              ),
            );
          }
          return ListView(
            children: [
             
              Padding(
                padding: EdgeInsets.only(left: widget.leftPadding,right: widget.rightPadding),
                child: Column(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(),
                    SignUpWithEmailForm(
                      width: MediaQuery.sizeOf(context).width/1.1618,
                    ),
                     
                    SignUpWithEmailButtons(
                      width:  MediaQuery.sizeOf(context).width/1.1618,
          
                    )
                  ],
                ),
              )
            ],
          );
        }
      );
  }
}