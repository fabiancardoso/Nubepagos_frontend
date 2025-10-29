import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';




class TransferLineText extends StatefulWidget {
  TransferLineText({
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
  @override
  State<TransferLineText> createState() => _TransferLineTextState();
}

class _TransferLineTextState extends State<TransferLineText> {
  bool obsText = false;
  @override 
  void initState() {
    obsText = widget.obscureText;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
   
   
    return TextFormField(
      forceErrorText: widget.forceErrorText,
      onTap: widget.onTap,
      keyboardType: widget.keyBoardType,
      obscureText: obsText,
      textAlign: widget.textAlign,
      controller: widget.controller,
      onChanged: (String value) {
        widget.onChanged!(value);
      },
      style: GoogleFonts.montserrat(
          color: Colors.white,
          fontSize: 25
          ),
      decoration: InputDecoration(
        isDense: true,
        hoverColor: Colors.black,
        filled: true,
        fillColor: Colors.black,
        prefixIconConstraints: BoxConstraints(
          minHeight: 0, minWidth: 0,
        ),
      
      
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: Colors.transparent
          )
        ),
 
        focusedBorder: InputBorder.none,
        hintStyle: GoogleFonts.montserrat(
          fontSize: 25,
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
    );
  }
}
