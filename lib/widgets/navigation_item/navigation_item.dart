import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NavigationItem extends StatefulWidget {
  NavigationItem({super.key,
   required this.label,
   required this.child,
   required this.onPressed,
   this.onSelectedColor,
   this.isSelected = false,
  });
  final Widget child;
  final String label;
  void Function() onPressed;
  bool isSelected;
  Color? onSelectedColor;
  @override
  State<NavigationItem> createState() => _NavigationItemState();
}

class _NavigationItemState extends State<NavigationItem> {
  @override
  Widget build(BuildContext context) {
    return TextButton.icon(onPressed: (){
      widget.onPressed!.call();
    },
     icon: widget.child
     ,label: Text(widget.label,
          style: GoogleFonts.montserrat(
          color:  widget.isSelected? Colors.indigoAccent : Colors.white
         ),
         ));
   
  }
}