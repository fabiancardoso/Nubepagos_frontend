import 'package:get/get.dart';
import 'package:nubepagos/core/responses/account_response.dart';
import 'package:nubepagos/core/utils/handle_failure.dart';
import 'package:nubepagos/features/account/data/models/account_model.dart';
import 'package:nubepagos/features/account/domain/use_cases/fetch_accounts_use_case.dart';
import 'package:nubepagos/features/account/presentation/state_managers/account_state.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class AccountStateManager extends GetxController{
  List<AccountModel> accounts = [];
  FetchAccountsUseCase fetchAccountsUseCase;
  AccountState state = AccountInitialState();
  AccountStateManager(this.fetchAccountsUseCase);
  
  Future<void> fetch()async{
    _changeToLoadingState();
    final SignInStateManager signInStateManager = Get.find();
    if(signInStateManager.userModel == null) return _changeToInitialState();
    AccountResponse response = await fetchAccountsUseCase.call(signInStateManager.userModel!.idToken);
    if(response.failure != null){
      reportFailure(response.failure!);
      return _changeToErrorState();
    }
    accounts = response.accounts!;
    _changeToSuccessState();
  }

  _changeToLoadingState(){
    state = AccountLoadingState();
    update();
  }

  _changeToSuccessState(){
    state = AccountSuccessState();
    update();
  }

  _changeToErrorState(){
    state = AccountFailureState();
    update();
  }
  _changeToInitialState(){
    state = AccountInitialState();
    update();
  }

}