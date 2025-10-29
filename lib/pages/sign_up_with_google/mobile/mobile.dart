import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/features/notifications/presentation/state_managers/get_fcm_token/get_fcm_token.dart';
import 'package:nubepagos/features/notifications/presentation/state_managers/message_notification/message_notification.dart';
import 'package:nubepagos/pages/sign_up_in_progress/sign_up_in_progress.dart';
import 'package:nubepagos/pages/sign_up_with_google/widgets/sign_up_with_google_widget.dart';

import '../../../app_routes.dart';
import '../../../features/account/presentation/state_managers/account_state_manager.dart';
import '../../../features/notifications/data/data_sources/fcm_remote_data_source.dart';
import '../../../features/notifications/data/repositories/push_message_repository_impl.dart';
import '../../../features/notifications/domain/use_cases/request_permission.dart';
import '../../../widgets/LineText/LineText.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import '../../../features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state.dart';
import '../../../features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state_manager.dart';

class MobileSignUpWithGooglePage extends StatefulWidget {
  const MobileSignUpWithGooglePage({super.key});

  @override
  State<MobileSignUpWithGooglePage> createState() => _MobileSignUpWithGooglePageState();
}

class _MobileSignUpWithGooglePageState extends State<MobileSignUpWithGooglePage> {
  TextEditingController _cuilController = TextEditingController();
  @override
  Widget build(BuildContext context) {
  
     return Scaffold(
      backgroundColor: Colors.black,
      body: ListView(
        children: [
          Gap(MediaQuery.sizeOf(context).height/4.5),
          SignUpWithGoogleWidget(width: MediaQuery.sizeOf(context).width/1.1618)
        ],
      ),
    );
  }
}