import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/pages/sign_up_with_email/widgets/buttons.dart';
import 'package:nubepagos/pages/sign_up_with_email/widgets/form.dart';
import 'package:nubepagos/widgets/app_brand/app_brand.dart';

class DesktopSignUpWithEmailPage extends StatefulWidget {
  const DesktopSignUpWithEmailPage({super.key});

  @override
  State<DesktopSignUpWithEmailPage> createState() => _DesktopSignUpWithEmailPageState();
}

class _DesktopSignUpWithEmailPageState extends State<DesktopSignUpWithEmailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppBrand(
          fontSize: 18,
          color: Colors.white,
        ),
      ),
      body: ListView(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                     Column(
                      spacing: 20,
                      children: [
                        Text("Crea tu cuenta",
                         style: GoogleFonts.montserrat(
                          fontSize: 24,
                          fontWeight: FontWeight.bold
                         ),
                        ),
                        SignUpWithEmailForm(
                          width: MediaQuery.sizeOf(context).width/3.1618,
                        ),
                        SignUpWithEmailButtons(
                          width:  MediaQuery.sizeOf(context).width/3.1618,
                   
                        )
                      ],
                     ),
                     SizedBox(
                      height: MediaQuery.sizeOf(context).height/1.8,
                       child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                                 
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width/4,
                            child: Text("La billetera virtual que te entiende.",
                                              
                             style: GoogleFonts.montserrat(
                              fontSize:  20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white
                             ),
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width/4,
                            child: Text("Gestiona tus finanzas de forma segura, rápida y sin complicaciones. Tu futuro financiero empieza aquí",
                              style: GoogleFonts.montserrat(
                              fontSize:  14,
                            color: Colors.white
                             ),
                            ),
                          )
                        ],
                       ),
                     )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}