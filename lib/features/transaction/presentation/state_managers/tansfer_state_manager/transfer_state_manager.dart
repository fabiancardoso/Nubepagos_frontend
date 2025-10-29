

import 'package:get/get.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';
import 'package:nubepagos/core/states/field_states.dart';
import 'package:nubepagos/core/utils/validators/transfer_validator.dart';
import 'package:nubepagos/features/account/domain/entities/account.dart';
import 'package:nubepagos/features/transaction/domain/use_cases/transfer_money_use_case.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import 'state.dart';

class TransferStateManager extends AppStateManager{
  TransferMoneyUseCase transferMoneyUseCase;
  TransferStateManager(this.transferMoneyUseCase);
  FieldState amountState = FieldIsOkState(); 
  Account? originAccount;
  double amount = 0;
  int originAccountID = 0;
  int recipientAccountID = 0;
  setAmount(double amount){
    changeAmountStateToFieldIsOk();
    String? failedAmountMessage = TransferValidator.validate(originAccount!, amount);
    if(failedAmountMessage != null){
      changeAmountStateToInsufficientBalanceState(failedAmountMessage);
    }
    this.amount = amount;
    update();
  }
  setOriginAccount(Account account){
    originAccount = account;
    update();
  }
  setOriginAccountID(int accountID){
   originAccountID = accountID;
   update();
  }
  setRecipientAccountID(int accountID){
   recipientAccountID = accountID;
   update();
  }

  changeAmountStateToFieldIsOk(){
    amountState = FieldIsOkState();
    update();
  }

  changeAmountStateToInsufficientBalanceState(String message){
    amountState = InsufficientBalanceState(message);
    update();
  }

  Future<void> sendMoney()async{
    String? failedAmountMessage = TransferValidator.validate(originAccount!, amount);
    if(failedAmountMessage != null){
      return changeAmountStateToInsufficientBalanceState(failedAmountMessage);
    }
     changeToLoadingState();
     SignInStateManager signInStateManager = Get.find();
     if(signInStateManager.userModel == null) return changeToInitialState();
     int response = await transferMoneyUseCase.call(originAccountID,recipientAccountID ,amount, signInStateManager.userModel!.idToken);
     if(response == 200){
      return changeToSuccessState();
     }
     changeToErrorState(); 
  }
}