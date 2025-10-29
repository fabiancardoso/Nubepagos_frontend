import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_up/sign_up_state.dart';

import '../../../features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart';
import '../../../features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state.dart';
import '../../../features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state_manager.dart';

class SignUpInProgressView extends StatefulWidget {
  const SignUpInProgressView({super.key,
   required this.leftPadding,
   required this.rightPadding
  });
  final double leftPadding;
  final double rightPadding;
  @override
  State<SignUpInProgressView> createState() => _SignUpInProgressViewState();
}

class _SignUpInProgressViewState extends State<SignUpInProgressView> {
  @override
  Widget build(BuildContext context) {
    SignUpWithGoogleStateManager signUpWithGoogleStateManager = Get.find();
    SignUpStateManager signUpStateManager = Get.find();
    return Center(
          child: Padding(
            padding: EdgeInsets.only(left: widget.leftPadding,right: widget.rightPadding),
            child: GetBuilder<SignUpStateManager>(
                          init: signUpStateManager,
              builder: (_) {
                return GetBuilder<SignUpWithGoogleStateManager>(
                              init: signUpWithGoogleStateManager,
                  builder: (_) {
                    if(signUpStateManager.state is SignUpErrorState || signUpWithGoogleStateManager.state is SignUpWithGoogleErrorState){
                      Navigator.pop(context);
                     
                    }
                    return Column(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                      width: 90,
                      height: 30,
                      child: LoadingIndicator(indicatorType: Indicator.ballPulse,
                       colors: [Colors.indigoAccent,],
                       strokeWidth: 2,
                      ),
                    ),
                        if(signUpWithGoogleStateManager.state is SignUpWithGoogleLoadingState)
                          Text("Conectando con tu cuenta de Google, esto tomará unos segundos.")
                        else        
                          Text("Estamos creando su cuenta. Este proceso tomará varios segundos.")
                      ],
                    );
                  }
                );
              }
            ),
          ),
        );
  }
}