import 'package:get/get.dart';
import 'package:nubepagos/core/responses/account_user_response.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';
import 'package:nubepagos/core/utils/handle_failure.dart';
import 'package:nubepagos/features/account/domain/use_cases/fetch_accounts_use_case.dart';
import 'package:nubepagos/features/transaction/data/models/account_user_model.dart';
import 'package:nubepagos/features/transaction/domain/use_cases/fetch_account_by_identifier_use_case.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

import '../../domain/entities/account_user.dart';

class FetchAccountStateManager extends AppStateManager{
  AccountUser? accountUser;
  FetchAccountByIdentifierUseCase fetchAccountByIdentifierUseCase;
  String identifier = "";
  FetchAccountStateManager(this.fetchAccountByIdentifierUseCase);

  Future<void> fetchByIdentifier()async{
    changeToLoadingState();
    SignInStateManager signInStateManager = Get.find();
    if(signInStateManager.userModel == null){
      changeToInitialState();
      return;
    }
    AccountUserResponse response = await fetchAccountByIdentifierUseCase.call(identifier, signInStateManager.userModel!.idToken);
    if(response.failure != null){
      reportFailure(response.failure!);
      return changeToErrorState();
    }
    accountUser = response.accountUser;
    changeToSuccessState();
   }

   setAccountUser(AccountUser accountUser){
      this.accountUser = accountUser;
      update();
   }
  
  setIdentifier(String identifier){
    this.identifier = identifier;
    update();
  }
   

}