
import 'package:flutter/material.dart';
import 'package:nubepagos/features/contacts/domain/entities/contact.dart';

class ContactsListTile extends StatefulWidget {
  const ContactsListTile({super.key,required this.contact, required this.onTap});
  final Contact contact;
  final void Function() onTap;
  @override
  State<ContactsListTile> createState() => _ContactsListTileState();
}

class _ContactsListTileState extends State<ContactsListTile> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      visualDensity: VisualDensity.compact,
      dense: true,
      leading: CircleAvatar(
        backgroundImage: NetworkImage(widget.contact.photoURl),
      ),
      title: Text("${widget.contact.name} ${widget.contact.lastname}"),
      trailing: Icon(Icons.arrow_forward_ios, size: 15,),
      onTap: (){
        widget.onTap();
      },
    );
  }
}