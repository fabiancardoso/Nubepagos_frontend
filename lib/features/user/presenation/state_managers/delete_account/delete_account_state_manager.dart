

import 'package:get/get.dart';
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

import '../../../domain/use_cases/delete_account_use_case.dart';

class DeleteAccountStateManager extends AppStateManager{
  DeleteAccountUseCase deleteAccountUseCase;
  DeleteAccountStateManager(this.deleteAccountUseCase);

  Future<void> delete()async{
    changeToLoadingState();
    SignInStateManager signInStateManager = Get.find();
    int responseStatusCode = await deleteAccountUseCase.call(signInStateManager.userModel!.idToken);
    if(responseStatusCode == 200){
      
      changeToSuccessState();
      signInStateManager.deleteUser();
      return Get.toNamed(Routes.MAIN);
    }
    changeToErrorState();
  }
}