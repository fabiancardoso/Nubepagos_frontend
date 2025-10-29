import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/widgets/terms_and_conditions/show_terms_and_conditiones_dialog.dart' show ShowTermsAndConditionesDialog;

class TermsAndConditionsAction extends StatefulWidget {
  TermsAndConditionsAction({super.key,
   this.isReadTermsAndConditions = false,
   required this.width,
   required this.onCheck,
  });
  bool isReadTermsAndConditions;
  final double width;
  final void Function(bool? value) onCheck;
  @override
  State<TermsAndConditionsAction> createState() => _TermsAndConditionsActionState();
}

class _TermsAndConditionsActionState extends State<TermsAndConditionsAction> {
  @override
  Widget build(BuildContext context) {
    return  SizedBox(
                       width: widget.width,
                       child: Row(
                          //mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min, 
                          children: [
                            Checkbox(value: widget.isReadTermsAndConditions, onChanged: (value){
                              widget.onCheck(value);
                            }),
                            InkWell(onTap: (){
                              ShowTermsAndConditionesDialog(context);
                            }, child: Text("Acepto los términos y condiciones.",
                             style: GoogleFonts.montserrat(
                              color: Colors.indigoAccent
                             ),
                            ))
                          ],
                        ),
                     );  
  }
}