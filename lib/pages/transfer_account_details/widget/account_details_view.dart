import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/states/states.dart';
import '../../../features/contacts/presentation/state_managers/save_contact_state_manager.dart';
import '../../../features/transaction/presentation/state_managers/fetch_account_state_manager.dart';

class AccountDetailsView extends StatefulWidget {
  AccountDetailsView({super.key,
   this.child ,
   required this.leftPadding,
   required this.rightPadding,
   required this.platfotm
  });
  Widget? child;
  final double leftPadding;
  final double rightPadding;
  final String platfotm;
  @override
  State<AccountDetailsView> createState() => _AccountDetailsViewState();
}

class _AccountDetailsViewState extends State<AccountDetailsView> {
 
  @override
  Widget build(BuildContext context) {
    FetchAccountStateManager fetchAccountStateManager = Get.find();
    SaveContactStateManager saveContactStateManager = Get.find();
    return GetBuilder<FetchAccountStateManager>(
      init: fetchAccountStateManager,
      builder: (_) {
        if(fetchAccountStateManager.state is LoadingState){
           return Center(
            child: CircularProgressIndicator(
              
            ),
           );
         }
        return Padding(
          padding: EdgeInsets.only(left: widget.leftPadding,right: widget.rightPadding),
          child: Column(
                    spacing: 10,
                    mainAxisAlignment: widget.platfotm.toLowerCase() !="mobile"? MainAxisAlignment.center : MainAxisAlignment.start,
                    children: [
                     ListTile(
                      title:  Text("Verificá los datos",
                      textAlign: TextAlign.left,
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w500
                      ),
                      ),
                     ),
                      Column(
                        spacing: 1,
                        children: [
                            Text("${fetchAccountStateManager.accountUser!.name} ${fetchAccountStateManager.accountUser!.lastname}"),
                            Text("Cuil: ${fetchAccountStateManager.accountUser!.cuil}"),
                            Text("Alias: ${fetchAccountStateManager.accountUser!.alias}")
                      ],),
                      const Gap(20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 4,
                        children: [
                          Checkbox(value: saveContactStateManager.isCheckedToSave, onChanged: (value){
                             setState(() {
                              if(value != null){
                               saveContactStateManager.setCheck(true);
                               return;
                              }
                              saveContactStateManager.setCheck(false);
                             });
                          }),
                          Text("Agregar a contactos")
                        ],
                      ),
                      if(widget.child != null) widget.child!
                    ],
                  ),
        );
      }
    );
  }
}