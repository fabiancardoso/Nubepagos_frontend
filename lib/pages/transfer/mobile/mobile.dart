import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/features/contacts/presentation/widgets/contacts_list/contacts_list_view.dart';
import 'package:nubepagos/pages/transfer/widgets/go_to_transfer_new_account_button.dart';

class MobileTransferPage extends StatefulWidget {
  const MobileTransferPage({super.key});

  @override
  State<MobileTransferPage> createState() => _MobileTransferPageState();
}

class _MobileTransferPageState extends State<MobileTransferPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
              title: Text("Transferir"),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          ContactsListView(
            leftPadding: 0,
            rightPadding: 0,
          )
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: GoToTransferNewAccountButton(width: MediaQuery.sizeOf(context).width/1.12),
     
    );
  }
}