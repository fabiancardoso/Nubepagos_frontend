import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../app_routes.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import '../../../widgets/LineText/LineText.dart';

class DesktopSignInPage extends StatefulWidget {
  const DesktopSignInPage({super.key});

  @override
  State<DesktopSignInPage> createState() => _DesktopSignInPageState();
}

class _DesktopSignInPageState extends State<DesktopSignInPage> {
   TextEditingController _emailController = TextEditingController();
  TextEditingController _passController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final SignInStateManager signInStateManager = Get.find();
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Row(
              spacing: 50,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("NubePagos",
                   
                           style: GoogleFonts.mPlus1(
                                           color: Colors.white,
                                           fontWeight: FontWeight.bold,
                                           fontSize: 28
                                          ),
                           ),
                           Text(
                            "Bienvenido de nuevo",
                        
                            style: GoogleFonts.montserrat(
                              color: Colors.white,
                              fontSize: 35,
                              fontWeight: FontWeight.w500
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Column(
                        spacing: 2,
                         children: [
                           LineText(
                            width: MediaQuery.sizeOf(context).width/3.1618,
                            controller: _emailController,
                            icon: Icon(null),
                            labelText: "Email",
                            keyBoardType: TextInputType.emailAddress,
                            onChanged: (value){
                              signInStateManager.setEmail(value);
                            },
                           ),
                           LineText(
                            width: MediaQuery.sizeOf(context).width/3.1618,
                            controller: _passController,
                            icon: Icon(null),
                            labelText: "Password",
                            obscureText: true,
                            prefixIconVisible: true,
                            onChanged: (value){
                              signInStateManager.setPassword(value);
                            },
                           ),
                         ],
                       ),
                       Column(
                        spacing: 15,
                         children: [
                           SizedBox(
                            width: MediaQuery.sizeOf(context).width/3.1618,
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
                            width: MediaQuery.sizeOf(context).width/3.1618,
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
                            width: MediaQuery.sizeOf(context).width/3.1618,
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
                           Row(
                            children: [
                                Text("¿No tienes cuenta?"),
                                TextButton(onPressed: (){
                                   Get.toNamed(Routes.SIGNUP);
                                }, child: Text("Registrate",
                                 style: GoogleFonts.montserrat(
                                   color: Colors.indigoAccent
                                 ),
                                ))
                            ],
                           )
                         ],
                       ),
                  ],
                )
              ],
            ),
          )
        ],
      )
    );
  }
}