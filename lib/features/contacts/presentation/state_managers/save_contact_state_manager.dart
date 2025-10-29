

import 'package:get/get.dart';
import 'package:nubepagos/core/responses/contact_response.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';
import 'package:nubepagos/core/utils/handle_failure.dart';
import 'package:nubepagos/features/account/domain/entities/account.dart';
import 'package:nubepagos/features/contacts/domain/use_cases/save_contact_use_case.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class SaveContactStateManager extends AppStateManager{
  AccountBase? account;
  SaveContactUseCase saveContactUseCase;
  SaveContactStateManager(this.saveContactUseCase,{this.isCheckedToSave=false});
  bool isCheckedToSave;

  setAccount(AccountBase account){
    this.account = account;
    update();
  }

  setCheck(bool check){
    isCheckedToSave = check;
    update();
  }

  Future<void> save()async{
    changeToLoadingState();
    SignInStateManager signInStateManager = Get.find();
    if(account == null) return;
    SaveContactResponse response = await saveContactUseCase.call(account!, signInStateManager.userModel!.idToken);
    if(response.failure != null){
      reportFailure(response.failure!);
      return changeToErrorState();
    }
    isCheckedToSave = false;
    changeToSuccessState();
  }
}