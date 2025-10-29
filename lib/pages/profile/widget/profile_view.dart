import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/core/states/states.dart';
import '../../../features/user/presenation/state_managers/delete_account/delete_account_state_manager.dart';
import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key,required this.platform,required this.buttonsWidth,required this.leftPadding,required this.rightPadding});  
  final double leftPadding;
  final double rightPadding;
  final double buttonsWidth;
  final String platform;
  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    final SignInStateManager signInStateManager = Get.find();
    final DeleteAccountStateManager deleteAccountStateManager = Get.find();
    return   GetBuilder<DeleteAccountStateManager>(
      init: deleteAccountStateManager,
      builder: (_) {
        return GetBuilder<SignInStateManager>(
          init: signInStateManager,
          builder: (_) {
            if(deleteAccountStateManager.state is LoadingState || signInStateManager.userModel == null){
              return Center(
                child: CircularProgressIndicator(),
              );
            }
             
            return Center(
              child: Padding(
                padding: EdgeInsets.only(left: widget.leftPadding,right: widget.rightPadding),
                child:  Column(
                              spacing: 25,
                              children: [
                                Column(
                                  spacing: 2,
                                  children: [
                                    signInStateManager.userModel!.photoUrl != ""? SizedBox(
                                      width: 100,
                                      height: 100,
                                      child: CircleAvatar(
                                        backgroundImage: NetworkImage(signInStateManager.userModel!.photoUrl),
                                      ),
                                    ): Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9999),
                  color: Colors.black),
              child: Center(
                  child: Text(
                signInStateManager.userModel!.name[0],
                style: GoogleFonts.montserrat(
                    fontSize: 55,
                    fontWeight: FontWeight.w800,
                    color: Colors.white),
              ))),
                                    Text("${signInStateManager.userModel!.name} ${signInStateManager.userModel!.lastname}",
                                     style: GoogleFonts.montserrat(
                                       fontSize: 19,
                                       fontWeight: FontWeight.w500
                                     ),
                                    ),
                                    Text(signInStateManager.userModel!.email,
                                     style: GoogleFonts.montserrat(
                                       color: Colors.grey
                                     ),
                                    ),
                                    Text("CUIT/CUIL: ${signInStateManager.userModel!.cuil}",
                                     style: GoogleFonts.montserrat(
                                       color: Colors.grey
                                     ),
                                    ),
                                  ],
                                ),
                                Column(
                                  spacing: 10,
                                  children: [
                                  SizedBox(
                                    height: 40,
                                    width: widget.buttonsWidth,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(48, 181, 186, 214)
                              ),
                                      onPressed: (){
                                      signInStateManager.signOut();
                                    }, child: Text("Cerrar sesión",
                                     style: GoogleFonts.montserrat(
                                      color: Colors.white
                                     ),
                                    )),
                                  ),
                                  SizedBox(
                                    height: 40,
                                    width: widget.buttonsWidth,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red
                                      )
                                      ,onPressed: ()async{
                                        myShowDialog(context, ()async{
                                          Navigator.pop(context);
                                          await deleteAccountStateManager.delete();
                                         
                                        },
                                        widget.platform,
                                        widget.leftPadding,
                                        widget.rightPadding
                                        
                                        );
                                      }, child: Text("Eliminar cuenta",
                                       style: GoogleFonts.montserrat(
                                        color: Colors.white
                                       ),
                                      )),
                                  ),
                                ],)
                              ],
                            ),
              ),
            );
          }
        );
      }
    );
  }
}


myShowDialog(BuildContext context,Function() onPressDelete,String plarform,double leftPadding,double rightPadding){
  showDialog(context: context, builder: (context){
   return AlertDialog(
    icon: Icon(Icons.warning_sharp,
     color: Colors.indigoAccent,
    ),
    backgroundColor: const Color.fromARGB(255, 37, 38, 56),
     title: Text("¿Estás seguro que quieres eliminar tu cuenta?",
     textAlign: TextAlign.center,
      style: GoogleFonts.montserrat(
            color: Colors.white,
            fontWeight: FontWeight.bold
           ),
     ),
     content: SizedBox(
       child: Padding(
         padding: EdgeInsets.only(left: leftPadding,right: rightPadding ),
         child: Column(
          spacing: 15,
          children: [
            Text("Esta accion es permanente y no se puede deshacer. Perderás todos tus datos.",
             textAlign: TextAlign.center,
             style: GoogleFonts.montserrat(
              color: const Color.fromARGB(255, 172, 172, 172),
              fontSize: 14
             ),
            ),
            SizedBox(
              width: MediaQuery.sizeOf(context).width/1.14,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigoAccent
                )
                ,onPressed: (){
                onPressDelete();
              }, child: Text("Eliminar cuenta",
               style: GoogleFonts.montserrat(
                 color: Colors.white
               ),
              )),
            ),
            SizedBox(
              width: MediaQuery.sizeOf(context).width/1.14,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(48, 181, 186, 214)
                )
                ,onPressed: (){
                Navigator.pop(context);
              }, child: Text("Cancelar",
                style: GoogleFonts.montserrat(
              color: Colors.white
             ),
              )),
            ),
          ],
         ),
       ),
     ),
   );
  });
}