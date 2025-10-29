
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppBrand extends StatefulWidget {
  AppBrand({super.key,
   this.fontSize,
   this.color
  });
  double? fontSize;
  Color? color;
  @override
  State<AppBrand> createState() => _AppBrandState();
}

class _AppBrandState extends State<AppBrand> {
  @override
  Widget build(BuildContext context) {
    return Text("NUBEPAGOS",
     style: GoogleFonts.mPlus1(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: widget.fontSize
               ),
    );
  }
}