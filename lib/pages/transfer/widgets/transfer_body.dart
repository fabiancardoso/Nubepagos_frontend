import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/pages/transfer/widgets/go_to_transfer_new_account_button.dart';

import '../../../features/contacts/presentation/widgets/contacts_list/contacts_list_view.dart';

class TransferBody extends StatefulWidget {
  const TransferBody({super.key,
   required this.leftPadding,
   required this.rightPadding,
   required this.contactsLeftPadding,
   required this.contactsRightPadding,
  });
 final double leftPadding;
 final double rightPadding;
 final double contactsLeftPadding;
 final double contactsRightPadding;
  @override
  State<TransferBody> createState() => _TransferBodyState();
}

class _TransferBodyState extends State<TransferBody> {
  @override
  Widget build(BuildContext context) {
    return ListView(
        children: [
          Column(
            spacing: 30,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: widget.leftPadding,
                  right: widget.rightPadding,
                  top: 100,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Transferir dinero",
                     style: GoogleFonts.montserrat(
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                     ),
                    ),
                    GoToTransferNewAccountButton(width: 300)
                   
                  ],
                ),
              ),
               ContactsListView(
                leftPadding: widget.contactsLeftPadding,
                rightPadding: widget.contactsRightPadding,
              )
            ],
          )
        ],
      );
  }
}