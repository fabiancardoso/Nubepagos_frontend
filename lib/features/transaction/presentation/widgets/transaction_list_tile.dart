

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/features/user/domain/entities/user.dart';

import '../../domain/entities/transaction.dart';

class TransactionListTile extends StatefulWidget {
  const TransactionListTile({super.key,required this.transaction,required this.currentUser});
  final Transaction transaction;
  final User currentUser;
  @override
  State<TransactionListTile> createState() => _TransactionListTileState();
}

class _TransactionListTileState extends State<TransactionListTile> {

  String _getTitle(){
    if(widget.transaction.type == "Transferencia"){
      if(widget.transaction.originUser.id == widget.currentUser.id){
        return "Transferencia enviada";
      }
      return "Transferencia recibida";
    }
    return widget.transaction.type;
  }

  String _getPhotoUrl(){
    if(widget.transaction.originUser.id == widget.currentUser.id){
      return widget.transaction.recipientUser.photoUrl;
    }
      return  widget.transaction.originUser.photoUrl;
  
  }
 
    String _getFirstLetterOfName(){
    if(widget.transaction.originUser.id == widget.currentUser.id){
      return widget.transaction.recipientUser.name[0];
    }
      return  widget.transaction.originUser.name[0];
  
  }


  String _getSubtitle(){

    if(widget.transaction.originUser.id == widget.currentUser.id){
      return "a ${widget.transaction.originUser.name}" ;
    }
      return  "de ${widget.transaction.originUser.name}";
  
  }


  String _getAmount(){
    if(widget.transaction.originUser.id == widget.currentUser.id){
      return "- \$ ${widget.transaction.amount}" ;
    }
      return  "+ \$ ${widget.transaction.amount}";
  }

  Color _getTrailingTextColor(){
    if(widget.transaction.originUser.id == widget.currentUser.id){
      return Colors.redAccent;
    }
    return Colors.green;
  }
  @override
  Widget build(BuildContext context) {
    String photoURl = _getPhotoUrl();
    return ListTile(
      isThreeLine: true,
      leading: photoURl != ""? CircleAvatar(
        backgroundImage: NetworkImage(photoURl),
      ): Container(
              width: 30,
              height: 40,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9999),
                  color: Colors.black),
              child: Center(
                  child: Text(
               _getFirstLetterOfName(),
                style: GoogleFonts.montserrat(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Colors.white),
              ))),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.transaction.timeAgo,
           style: GoogleFonts.montserrat(
            fontSize: 10
           ),
          ),
          Text(_getTitle()),
        ],
      ),
      subtitle: Text(_getSubtitle(),
      textAlign: TextAlign.left,
      ),
      trailing: Text(_getAmount(),
       style: GoogleFonts.montserrat(
          color: _getTrailingTextColor(),
          fontSize: 14,
          fontWeight: FontWeight.w400
       ),
      ),
    );
  }
}