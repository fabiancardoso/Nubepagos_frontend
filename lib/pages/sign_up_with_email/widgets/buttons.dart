import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/widgets/terms_and_conditions/terms_and_conditions_action.dart';

import '../../../app_routes.dart';
import '../../../features/account/presentation/state_managers/account_state_manager.dart';
import '../../../features/notifications/presentation/state_managers/get_fcm_token/get_fcm_token.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import '../../../features/user/presenation/state_managers/sign_up/sign_up_state.dart';
import '../../../features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart';
import '../../../widgets/terms_and_conditions/show_terms_and_conditiones_dialog.dart';
import '../../sign_up_in_progress/sign_up_in_progress.dart';

class SignUpWithEmailButtons extends StatefulWidget {
  const SignUpWithEmailButtons({super.key,
   required this.width,

  });
  final double width;

  @override
  State<SignUpWithEmailButtons> createState() => _SignUpWithEmailButtonsState();
}

class _SignUpWithEmailButtonsState extends State<SignUpWithEmailButtons> {
  bool isReadTermsAndConditions = false;
  @override
  Widget build(BuildContext context) {
      final SignUpStateManager signUpStateManager = Get.find();
    final SignInStateManager signInStateManager = Get.find();
    final GetFcmTokenStateManager getFcmTokenStateManager = Get.find();
    final AccountStateManager accountStateManager = Get.find();
    return    Column(
                    spacing: 15,
                    children: [
                      TermsAndConditionsAction(width: widget.width,
                      isReadTermsAndConditions: isReadTermsAndConditions,
                      onCheck: (value){
                              setState(() {
                                isReadTermsAndConditions = value!;
                              });
                            },
                      ),
                       SizedBox(
                         width: widget.width,
                        child: AbsorbPointer(
                          absorbing: !isReadTermsAndConditions,
                          child: ElevatedButton(
                             style: ElevatedButton.styleFrom(
                              backgroundColor: isReadTermsAndConditions? Colors.indigoAccent : const Color.fromARGB(88, 83, 109, 254),
                            ),
                            onPressed: ()async{
                            if(!signUpStateManager.isValidFields()) return;
                            await signUpStateManager.signUp(context);
                            if(signUpStateManager.userModel != null){
                              signInStateManager.setUser(signUpStateManager.userModel!,"emailAndPass");
                              try{
                                    await getFcmTokenStateManager.getFcmToken();
                                    await getFcmTokenStateManager.saveFCMToken();
                                  }catch(e){
                                    print(e);
                                  }
                                await Future.delayed(const Duration(seconds: 8),()async{
                                  await accountStateManager.fetch();
                                  signUpStateManager.changeToSuccessState();
                                  Get.toNamed(Routes.HOME);
                                });
                            
                            }
                          }, child: Text("Sign up",
                           style: GoogleFonts.montserrat(
                            color: Colors.white
                           ),
                          )),
                        ),
                      ),
                      
                         SizedBox(
                          width: widget.width,
                           child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                           
                            children: [
                              Expanded(
                                child: Divider(
                                  thickness: 1,
                                  color: Colors.white,
                                ),
                              ),
                              Padding(
                           
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text("O continua con"),
                              ),
                              Expanded(
                                child: Divider(
                                  thickness: 1,
                                  color: Colors.white,
                                ),
                              )
                            ],
                           ),
                         ),  
                     SizedBox(
                      width: widget.width,
                       child: ElevatedButton(onPressed: (){}, 
                        style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                    color: Colors.white
                                  ),
                                  borderRadius: BorderRadius.circular(7)
                                ),
                                
                              )
                       ,child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 10,
                               children: [
                                 Image.asset("./images/google_logo.png",
                                 width: 20,
                                 height: 20,
                                 ),
                                 Text("Sign up with Google",
                                  style: GoogleFonts.montserrat(
                                    color: Colors.white
                                  ),
                                 ),
                               ],
                             )),
                     )
                    ],
                  );
  }
}