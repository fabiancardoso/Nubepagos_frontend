import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';




class LineText extends StatefulWidget {
  LineText({
    super.key,
    required this.onChanged,
    this.onTap,
    this.hintText = "",
    required this.controller,
    this.labelText = "",
    required this.icon,
    this.obscureText = false,
    this.keyBoardType,
    this.prefixIconVisible = false,
    required this.width, 
    this.textAlign = TextAlign.start,
    this.validator,
    this.forceErrorText
  });
  final void Function(String text)? onChanged;
  final void Function()? onTap;
  final String hintText;
  final TextEditingController controller;
  final String labelText;
  TextInputType? keyBoardType;
  final Icon icon;
  bool obscureText;
   bool prefixIconVisible;
  final double width;
  final TextAlign textAlign; 
  String? forceErrorText;
  String? Function(String?)? validator;  

  @override
  State<LineText> createState() => _LineTextState();
}

class _LineTextState extends State<LineText> {
  bool obsText = false;
  @override 
  void initState() {
    obsText = widget.obscureText;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
   
   
    return Container(
        height: 70,
        width: widget.width,
        decoration: const BoxDecoration(
         // color: Colors.black,
            borderRadius: BorderRadius.all(Radius.circular(6))),
        child: TextFormField(
          forceErrorText: widget.forceErrorText,
          validator: widget.validator,
          onTap: widget.onTap,
          keyboardType: widget.keyBoardType,
          obscureText: obsText,
          textAlign: widget.textAlign,
          controller: widget.controller,
          onChanged: (String value) {
            widget.onChanged!(value);
          },
          style: GoogleFonts.montserrat(
              color: const Color.fromARGB(255, 100, 100, 100)),
          decoration: InputDecoration(
            hoverColor: Colors.grey.shade300,
          //  filled: true,
           // fillColor: const Color.fromARGB(255, 41, 41, 41),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.transparent
              )
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.indigoAccent,width: 2)
            ),
            hintStyle: GoogleFonts.montserrat(
              fontSize: 12,
                color: Colors.white),
            hintText: widget.hintText,
           // border: UnderlineInputBorder(),
            labelText: widget.labelText,
            labelStyle: GoogleFonts.montserrat(
              fontSize: 12,
              color: Colors.white,
            ),
            prefixIcon: widget.icon,
             suffixIcon: widget.prefixIconVisible? (obsText? IconButton(onPressed: (){
                setState(() {
                  obsText = false;
                });
            }, icon: Icon(Icons.visibility_off)): IconButton(onPressed: (){
              setState(() {
                obsText = true;
              });
            }, icon: Icon(Icons.visibility))) : null
          ),
        ));
  }
}
