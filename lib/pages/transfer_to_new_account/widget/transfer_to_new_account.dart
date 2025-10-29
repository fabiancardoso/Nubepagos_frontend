import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/states/states.dart';
import '../../../features/transaction/presentation/state_managers/fetch_account_state_manager.dart';
import '../../../widgets/LineText/LineText.dart';

class TransferToNewAccountWidget extends StatefulWidget {
  TransferToNewAccountWidget({super.key,
   required this.leftPadding,
   required this.rightPadding,
   required this.topPadding,
   this.buttonChild
  });
 final double leftPadding;
 final double rightPadding;
 final double topPadding;
 Widget? buttonChild;
  @override
  State<TransferToNewAccountWidget> createState() => _TransferToNewAccountWidgetState();
}

class _TransferToNewAccountWidgetState extends State<TransferToNewAccountWidget> {
   TextEditingController _textController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final FetchAccountStateManager fetchAccountStateManager = Get.find();
    return  GetBuilder<FetchAccountStateManager>(
        init: fetchAccountStateManager,
        builder: (_) {
          if(fetchAccountStateManager.state is LoadingState){
             return Center(
              child: CircularProgressIndicator(),
             );
          }
          return ListView(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: widget.leftPadding,
                  right: widget.rightPadding,
                  top: widget.topPadding
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  spacing: 10,
                  children: [
                    Text("¿A quien le vas a transferir?",
                    
                     style: GoogleFonts.montserrat(
                      color: Colors.white
                     ),
                    ),
                    LineText(onChanged: (value){
                         fetchAccountStateManager.setIdentifier(value);
                    },labelText: "CBU, CVU o Alias" ,controller: _textController, icon: Icon(null), width: MediaQuery.sizeOf(context).width/1.1618),
                    if(widget.buttonChild != null) widget.buttonChild!
                  ],
                ),
              )
            ],
          );
        }
      );
  }
}