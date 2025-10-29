import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/core/states/field_states.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart';
import 'package:nubepagos/widgets/terms_and_conditions/show_terms_and_conditiones_dialog.dart';

import '../../../app_routes.dart';
import '../../../features/account/presentation/state_managers/account_state_manager.dart';
import '../../../features/notifications/presentation/state_managers/get_fcm_token/get_fcm_token.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import '../../../features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state_manager.dart';
import '../../../widgets/LineText/LineText.dart';
import '../../../widgets/terms_and_conditions/terms_and_conditions_action.dart';
import '../../sign_up_in_progress/sign_up_in_progress.dart';

class SignUpWithGoogleWidget extends StatefulWidget {
  const SignUpWithGoogleWidget({super.key,
   required this.width
  });
  final double width;

  @override
  State<SignUpWithGoogleWidget> createState() => _SignUpWithGoogleWidgetState();
}

class _SignUpWithGoogleWidgetState extends State<SignUpWithGoogleWidget> {
  TextEditingController _cuilController = TextEditingController();
  bool isReadTermsAndConditions = false;
  @override
  Widget build(BuildContext context) {
    GetFcmTokenStateManager getFcmTokenStateManager = Get.find();
    final SignUpWithGoogleStateManager signUpWithGoogleStateManager = Get.find();
    final SignInStateManager signInStateManager = Get.find();
    final AccountStateManager accountStateManager = Get.find();
    return  Center(
      child: Column(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("NUBEPAGOS",
                    style: GoogleFonts.mPlus1(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 28
                 ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        
                         GetBuilder<SignUpWithGoogleStateManager>(
          init: signUpWithGoogleStateManager,
                          builder: (_) {
                            return LineText(
                              forceErrorText: signUpWithGoogleStateManager.cuilState is FieldErrorState? (signUpWithGoogleStateManager.cuilState as FieldErrorState).message : null,
                              labelText: "Cuil",
                              keyBoardType: TextInputType.number,
                              onChanged: (value){
                                signUpWithGoogleStateManager.setCuil(value);
                              }, controller: _cuilController, icon: Icon(null), width: widget.width);
                          }
                        ),
                       TermsAndConditionsAction(width: widget.width,
                      isReadTermsAndConditions: isReadTermsAndConditions,
                      onCheck: (value){
                              setState(() {
                                isReadTermsAndConditions = value!;
                              });
                            },
                      ),
                       const Gap(10),
                        SizedBox(
                           width: widget.width,
                          child: AbsorbPointer(
                            absorbing: !isReadTermsAndConditions,
                            child: ElevatedButton(
                              
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isReadTermsAndConditions? Colors.indigoAccent : const Color.fromARGB(88, 83, 109, 254),
                              ),
                              onPressed: ()async{
                             
                              if(signUpWithGoogleStateManager.isValidCuil()){
                                await signUpWithGoogleStateManager.signUp(context);
                              }else{
                                return;
                              }
                              if(signUpWithGoogleStateManager.cuilState is FieldErrorState) return;
                              if(signUpWithGoogleStateManager.userModel != null){
                                signInStateManager.setUser(signUpWithGoogleStateManager.userModel!,"google");
                                try{
                                  await getFcmTokenStateManager.getFcmToken();
                                  await getFcmTokenStateManager.saveFCMToken();
                                }catch(e){
                                  print(e);
                                }
                              await Future.delayed(const Duration(seconds: 8),()async{
                                await accountStateManager.fetch();
                                signUpWithGoogleStateManager.changeToSuccessState();
                                Get.toNamed(Routes.HOME);
                              });
                                                  
                                
                              }else{
                                
                              }
                            }, child: Text("Continue",
                             style: GoogleFonts.montserrat(
                              color: Colors.white
                             ),
                            )),
                          ),
                        )  
                      ],
                    ),
                    
                  ],
                ),
    );
  }
}