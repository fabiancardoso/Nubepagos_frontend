
import 'package:get/get.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';
import 'package:nubepagos/core/utils/handle_failure.dart';
import 'package:nubepagos/features/transaction/domain/entities/transaction.dart';
import 'package:nubepagos/features/transaction/domain/use_cases/fetch_all_transactions_use_case.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

import '../../../../core/responses/transaction_response.dart';

class TransactionStateManager extends AppStateManager{
  late List<Transaction> transactions;
  FetchAllTransactionsUseCase fetchAllTransactionsUseCase;
  TransactionStateManager(this.fetchAllTransactionsUseCase){
    transactions = [];
  }

  // @override
  // void onInit() async{
  //   super.onInit();
  //   await fetchAll(); 
  // }
  
  Future<void> fetchAll()async{
    changeToLoadingState();
    SignInStateManager signInStateManager = Get.find();
    TransactionResponse response = await fetchAllTransactionsUseCase.call(signInStateManager.userModel!.idToken);
    if(response.failure != null){
      reportFailure(response.failure!);
      return changeToErrorState();
    }
    transactions = response.transactions!;
    changeToSuccessState();
  }
}