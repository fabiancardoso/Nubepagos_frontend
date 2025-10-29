import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/features/contacts/presentation/state_managers/fetch_contacts_state_manager.dart';
import 'package:nubepagos/features/contacts/presentation/widgets/contacts_list_tile/contacts_list_tile.dart';
import 'package:nubepagos/features/transaction/domain/entities/account_user.dart';

import '../../../../../pages/transfer_to_account/transfer_to_account.dart';
import '../../../../transaction/presentation/state_managers/fetch_account_state_manager.dart';

class ContactsListView extends StatefulWidget {
  const ContactsListView({super.key,
   required this.leftPadding,
   required this.rightPadding
  });
  final double leftPadding;
  final double rightPadding;
  @override
  State<ContactsListView> createState() => _ContactsListViewState();
}

class _ContactsListViewState extends State<ContactsListView> {
  @override
  Widget build(BuildContext context) {
    FetchContactsStateManager fetchContactsStateManager = Get.find();
    FetchAccountStateManager fetchAccountStateManager = Get.find();
    return Padding(
      padding: EdgeInsets.only(left: widget.leftPadding,right: widget.rightPadding),
      child: GetBuilder<FetchContactsStateManager>(
        init: fetchContactsStateManager,
        builder: (_) {
          if(fetchContactsStateManager.contacts.isEmpty){
            return SizedBox(
              height: MediaQuery.sizeOf(context).height/1.7,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Text("No hay contactos guardados"),
                  ),
                ],
              ),
            );
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                dense: true,
                visualDensity: VisualDensity.compact,
                title: Text("Enviar a",
                textAlign: TextAlign.left,
                  style: GoogleFonts.montserrat(
                    fontSize: 22,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 2,
                children: fetchContactsStateManager.contacts.map((contact){
                   return ContactsListTile(contact: contact,
                    onTap: (){
                      fetchAccountStateManager.setAccountUser(AccountUser(accountID: contact.id, name: contact.name, lastname: contact.lastname, email: "", cuil: "", alias: contact.alias, cvu: contact.cvu));
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>TransferToAccountPage()));
                    },
                   );
                }).toList(),
              ),
            ],
          );
        }
      ),
    );
  }
}