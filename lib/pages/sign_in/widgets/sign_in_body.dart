import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../app_routes.dart';
import '../../../core/states/field_states.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import '../../../widgets/LineText/LineText.dart';

class SignInBody extends StatefulWidget {
  const SignInBody({super.key,required this.leftPadding,required this.rightPadding});
  final double leftPadding;
  final double rightPadding;
  @override
  State<SignInBody> createState() => _SignInBodyState();
}

class _SignInBodyState extends State<SignInBody> {
   TextEditingController _emailController = TextEditingController();
  TextEditingController _passController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final SignInStateManager signInStateManager = Get.find();
    return GetBuilder<SignInStateManager>(
        init: signInStateManager,
        builder: (_) {
          if(signInStateManager.state is SignInLoadingState){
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
                  children: [
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width,
                      height: MediaQuery.sizeOf(context).height,
                      child: Column(
                        spacing: 24,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                           Column(
                            spacing: 1,
                             children: [
                               Text("NubePagos",
                               style: GoogleFonts.mPlus1(
                                               color: Colors.white,
                                               fontWeight: FontWeight.bold,
                                               fontSize: 28
                                              ),
                               ),
                               Text("Inicia sesión para acceder a tu billetera",
                                style: GoogleFonts.montserrat(
                                  color: Colors.grey,
                                  fontSize: 13
                                ),
                               )
                             ],
                           ),
                           
                           Column(
                            spacing: 2,
                             children: [
                               LineText(
                                forceErrorText: signInStateManager.emailState is FieldErrorState? (signInStateManager.emailState as FieldErrorState).message : null,
                                width: MediaQuery.sizeOf(context).width/1.1618,
                                controller: _emailController,
                                icon: Icon(null),
                                labelText: "Email",
                                keyBoardType: TextInputType.emailAddress,
                                onChanged: (value){
                                  signInStateManager.setEmail(value);
                                },
                               ),
                               LineText(
                                forceErrorText: signInStateManager.passwordState is FieldErrorState? (signInStateManager.passwordState as FieldErrorState).message : null,
                                width: MediaQuery.sizeOf(context).width/1.1618,
                                controller: _passController,
                                icon: Icon(null),
                                labelText: "Password",
                                obscureText: true,
                                prefixIconVisible: true,
                                onChanged: (value){
                                  signInStateManager.setPassword(value);
                                },
                               ),
                               if(signInStateManager.state is SignInIsUserNotFoundState) Text("Usuario o contraseña incorrectos",
                                style: GoogleFonts.montserrat(
                                  color: Colors.redAccent,
                                ),
                               )
                             ],
                           ),
                           Column(
                            spacing: 15,
                             children: [
                               SizedBox(
                                width: MediaQuery.sizeOf(context).width/1.1618,
                                 child: ElevatedButton(onPressed: ()async{
                                    await signInStateManager.signInWithEmailAndPassword();
                                    if(signInStateManager.userModel != null){
                                      Get.toNamed(Routes.HOME);
                                    }
                                 }, child: Text("Sign in",
                                   style: GoogleFonts.montserrat(
                                    color: Colors.white
                                  ),
                                 )),
                               ),
                
                               SizedBox(
                                width: MediaQuery.sizeOf(context).width/1.1618,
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
                                width: MediaQuery.sizeOf(context).width/1.1618,
                                 child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      side: BorderSide(
                                        color: Colors.white
                                      ),
                                      borderRadius: BorderRadius.circular(7)
                                    ),
                                    
                                  )
                                  ,onPressed: ()async{
                                    await signInStateManager.signInWithGoogle();
                                    if(signInStateManager.userModel != null){
                                      Get.toNamed(Routes.HOME);
                                    }
                                 }, child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  spacing: 10,
                                   children: [
                                     Image.asset("./images/google_logo.png",
                                     width: 20,
                                     height: 20,
                                     ),
                                     Text("Sign in with Google",
                                      style: GoogleFonts.montserrat(
                                        color: Colors.white
                                      ),
                                     ),
                                   ],
                                 )),
                               ),
                             ],
                           ),
                           
                      ],),
                    )
                  ],
                ),
              ),
            ],
          );
        }
      );
  }
}