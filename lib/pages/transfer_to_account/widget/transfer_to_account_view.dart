import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/features/transaction/presentation/state_managers/tansfer_state_manager/state.dart';
import 'package:nubepagos/pages/transfer_to_account/widget/go_to_home_button.dart';

import '../../../core/states/states.dart';
import '../../../features/transaction/presentation/state_managers/fetch_account_state_manager.dart';
import '../../../features/transaction/presentation/state_managers/tansfer_state_manager/transfer_state_manager.dart';
import '../../../features/transaction/presentation/widgets/completed_transfer.dart';
import '../../../features/transaction/presentation/widgets/transfer_error_widget.dart';
import '../../../features/transaction/presentation/widgets/transfer_line_text.dart';
import '../../../features/transaction/presentation/widgets/transfer_loading_widget.dart';

class TransferToAccountView extends StatefulWidget {
  const TransferToAccountView({super.key,required this.leftPadding,required this.rightPadding,this.child,required this.platform});
  final double leftPadding;
  final double rightPadding;
  final Widget? child;
  final String platform;
  @override
  State<TransferToAccountView> createState() => _TransferToAccountViewState();
}

class _TransferToAccountViewState extends State<TransferToAccountView> {
  TextEditingController _mountController = TextEditingController(text: "0");
  @override 
  void initState() {
    _mountController.addListener(() {
      String text = _mountController.text;

      // Evitar agregar varios $
      if (!text.startsWith('\$')) {
        _mountController.value = TextEditingValue(
          text: '\$' + text,
          selection: TextSelection.collapsed(offset: text.length + 1),
        );
      }
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    FetchAccountStateManager fetchAccountStateManager = Get.find();
    final TransferStateManager transferStateManager = Get.find();
    return  GetBuilder<TransferStateManager>(
        init: transferStateManager,
        builder: (_) {
        
          if(transferStateManager.state is LoadingState){
            return TransferLaodingWidget();
          }
          if(transferStateManager.state is ErrorState){
            return TransferErrorWidget();
          }
          if(transferStateManager.state is SuccessState){
            return CompletedTransferWidget(child: widget.platform.toLowerCase() != "mobile"? GoToHomeButton(width: MediaQuery.sizeOf(context).width/3.8):null,);
          }
          return Center(
            child: Padding(
              padding: EdgeInsets.only(left: widget.leftPadding,right: widget.rightPadding),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 10,
                children: [
                  Text("¿Cuanto le vas transferir a ${fetchAccountStateManager.accountUser!.name} ${fetchAccountStateManager.accountUser!.lastname}?"),
                  TransferLineText(
                    forceErrorText: transferStateManager.amountState is InsufficientBalanceState? (transferStateManager.amountState as InsufficientBalanceState).message : null,
                    keyBoardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    onChanged: (value){
                    value = value.replaceAll('\$', '');
                         
                    transferStateManager.setAmount(double.parse(value));
                  }, controller: _mountController, icon: Icon(null), width: MediaQuery.sizeOf(context).width/1.1618),
                  Text("Dinero en cuenta \$ ${transferStateManager.originAccount!.balance}",
                   style: GoogleFonts.montserrat(
                    color: Colors.white
                   ),
                  ),
                  if(widget.child != null) widget.child!
                ],
              ),
            ),
          );
        }
      );
  }
}