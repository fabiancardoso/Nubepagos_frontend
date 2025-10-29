import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class MainPageButtons extends StatefulWidget {
  const MainPageButtons({super.key,
   required this.onPressSignIn,
   required this.onPressSignUp,
   required this.width 
  });
  final void Function() onPressSignIn;
  final void Function() onPressSignUp;
  final double width;
  @override
  State<MainPageButtons> createState() => _MainPageButtonsState();
}

class _MainPageButtonsState extends State<MainPageButtons> {
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SizedBox(
        width: widget.width,
        child: ElevatedButton(onPressed: widget.onPressSignIn, child: Text("Sign in",
         style: GoogleFonts.montserrat(
          color: Colors.white
         ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.indigoAccent
        ),
        
        )),
      SizedBox(
        width: widget.width,
        child: TextButton(onPressed: widget.onPressSignUp, child: Text("Sign up",
        style: GoogleFonts.montserrat(
          color: Colors.indigoAccent
         ),
        )))
    ],);
  }
}