import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/core/states/states.dart';
import 'package:nubepagos/features/transaction/presentation/state_managers/transaction_state_manager.dart';
import 'package:nubepagos/features/transaction/presentation/widgets/transaction_list_tile.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class TransactionListView extends StatefulWidget {
  const TransactionListView({super.key,
   required this.leftPadding,
   required this.rightPadding
  });
 final double leftPadding;
 final double rightPadding;
  @override
  State<TransactionListView> createState() => _TransactionListViewState();
}

class _TransactionListViewState extends State<TransactionListView> {
  final TransactionStateManager transactionStateManager = Get.find();
  final SignInStateManager signInStateManager = Get.find();
 

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
        await transactionStateManager.fetchAll();
    });
    return Padding(
      padding: EdgeInsets.only(left: widget.leftPadding,right: widget.rightPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            dense: true,
            visualDensity: VisualDensity.compact,
            title: Text(" Transacciones",
            textAlign: TextAlign.left,
             style: GoogleFonts.montserrat(
              fontSize: 20,
              fontWeight: FontWeight.bold
             ),
            ),
            
          ),
          GetBuilder<TransactionStateManager>(
            
            init: transactionStateManager,
            builder: (_) {
              if(transactionStateManager.transactions.isEmpty){
                return SizedBox(
                  width: MediaQuery.sizeOf(context).width/1.12,
                  height: 200,
                  child: Center(
                    child: Text("No se han registrado transacciones."),
                  ),
                );
              }
              if(transactionStateManager.state is LoadingState){
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
              return Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: transactionStateManager.transactions.map((transaction){
                  return TransactionListTile(transaction: transaction, currentUser: signInStateManager.userModel!);
                }).toList(),
              );
            }
          ),
        ],
      ),
    );
  }
}