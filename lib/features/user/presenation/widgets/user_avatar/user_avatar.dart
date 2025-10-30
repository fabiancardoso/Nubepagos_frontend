import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class UserAvatar extends StatefulWidget {
  const UserAvatar({super.key});
  
  @override
  State<UserAvatar> createState() => _UserAvatarState();
}

class _UserAvatarState extends State<UserAvatar> {
  @override
  Widget build(BuildContext context) {
    final SignInStateManager signInStateManager = Get.find();
    return GetBuilder<SignInStateManager>(
      builder: (_){
        if(signInStateManager.userModel == null){
           return Center(
          child: CircularProgressIndicator(),
        );
        }
        return InkWell(
          onTap: () {
            Get.toNamed(Routes.PROFILE);
          },
          child: signInStateManager.userModel!.photoUrl != ""? CircleAvatar(
                                backgroundImage: NetworkImage(signInStateManager.userModel!.photoUrl,
                                  webHtmlElementStrategy: WebHtmlElementStrategy.fallback
                                ),
                              ): Container(
              width: 30,
              height: 40,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9999),
                  color: Colors.black),
              child: Center(
                  child: Text(
                signInStateManager.userModel!.name[0],
                style: GoogleFonts.montserrat(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Colors.white),
              ))),
        );
      });
  }
}