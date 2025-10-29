import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:nubepagos/core/states/states.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state_manager.dart';
import 'package:nubepagos/pages/sign_up_in_progress/widgets/sign_up_in_progress_view.dart';

import '../../../features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state.dart';

class SingUpInProgressMobilePage extends StatefulWidget {
  const SingUpInProgressMobilePage({super.key});

  @override
  State<SingUpInProgressMobilePage> createState() => _SingUpInProgressMobilePageState();
}

class _SingUpInProgressMobilePageState extends State<SingUpInProgressMobilePage> {
  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      body: SignUpInProgressView(leftPadding: 0, rightPadding: 0)
    );
  }
}