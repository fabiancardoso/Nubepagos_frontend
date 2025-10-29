import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AliasAndCbuSheet extends StatefulWidget {
  const AliasAndCbuSheet({super.key, required this.alias, required this.cvu});
  final String alias;
  final String cvu;

  @override
  State<AliasAndCbuSheet> createState() => _AliasAndCbuSheetState();
}

class _AliasAndCbuSheetState extends State<AliasAndCbuSheet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Column(children: [
            ListTile(
              title: Text("Alias"),
              subtitle: Text(widget.alias),
              trailing: IconButton(
                    icon: Icon(Icons.copy),
                    onPressed: (){
                      Clipboard.setData(ClipboardData(text: widget.alias));
                      Navigator.pop(context);
                      showSnackBar();
                    },
                  ),
            ),
             ListTile(
              title: Text("CVU"),
               subtitle: Text(widget.cvu),
              trailing: IconButton(
                     icon: Icon(Icons.copy),
                    onPressed: (){
                      Clipboard.setData(ClipboardData(text: widget.cvu));
                      Navigator.pop(context);
                      showSnackBar();
                    },
                  ),
            ),
          ],)
        ],
      ),
    );
  }
}



showSnackBar(){
  Get.snackbar("","",
        titleText: Text("Texto copiado",
         style: GoogleFonts.montserrat(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold
         ),
        ),
       
         duration: const Duration(seconds: 20),
         backgroundColor: const Color.fromARGB(108, 0, 0, 0),
         snackPosition: SnackPosition.BOTTOM
        );
}