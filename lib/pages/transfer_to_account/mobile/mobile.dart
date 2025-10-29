import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/core/states/states.dart';
import 'package:nubepagos/features/transaction/data/data_sources/transfer_data_source.dart';
import 'package:nubepagos/features/transaction/data/repositories/transfer_repository_impl.dart';
import 'package:nubepagos/features/transaction/domain/use_cases/transfer_money_use_case.dart';
import 'package:nubepagos/features/transaction/presentation/state_managers/tansfer_state_manager/transfer_state_manager.dart';
import 'package:nubepagos/features/transaction/presentation/widgets/completed_transfer.dart';
import 'package:nubepagos/features/transaction/presentation/widgets/transfer_error_widget.dart';
import 'package:nubepagos/features/transaction/presentation/widgets/transfer_loading_widget.dart';
import 'package:nubepagos/pages/transfer_to_account/widget/go_to_home_button.dart';
import 'package:nubepagos/pages/transfer_to_account/widget/transfer_button.dart';
import 'package:nubepagos/pages/transfer_to_account/widget/transfer_to_account_view.dart';
import 'package:nubepagos/widgets/LineText/LineText.dart';

import '../../../features/transaction/presentation/state_managers/fetch_account_state_manager.dart';
import '../../../features/transaction/presentation/widgets/transfer_line_text.dart';

class MobileTransferToAccountPage extends StatefulWidget {
  const MobileTransferToAccountPage({super.key});

  @override
  State<MobileTransferToAccountPage> createState() => _MobileTransferToAccountPageState();
}

class _MobileTransferToAccountPageState extends State<MobileTransferToAccountPage> {

  


  @override
  Widget build(BuildContext context) {
    final TransferStateManager transferStateManager = Get.find();
    return Scaffold(
      appBar: AppBar(
        
      ),
      body: TransferToAccountView(leftPadding: 0, rightPadding: 0,platform: "Mobile",),
      persistentFooterAlignment: AlignmentDirectional.center,
      persistentFooterButtons: [
        GetBuilder<TransferStateManager>(
          init: transferStateManager,
          builder: (_) {
            if(transferStateManager.state is InitialState){
            
            return TransferButton(width:  MediaQuery.sizeOf(context).width/1.1618);
            
            }
            if(transferStateManager.state is LoadingState){
              return SizedBox();
            
            }
            return GoToHomeButton(width: MediaQuery.sizeOf(context).width/1.1618);
          }
        )
      ],
    );
  }
}