
import 'package:get/get.dart';
import 'package:nubepagos/core/responses/contact_response.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';
import 'package:nubepagos/core/utils/handle_failure.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

import '../../domain/entities/contact.dart';
import '../../domain/use_cases/fetch_contacts_use_case.dart';

class FetchContactsStateManager extends AppStateManager{
  List<Contact> contacts = [];
  FetchContactsUseCase fetchContactsUseCase;
  FetchContactsStateManager(this.fetchContactsUseCase);

  Future<void> fetchAll()async{
    changeToLoadingState();
    final SignInStateManager signInStateManager = Get.find();
    ContactResponse response = await fetchContactsUseCase.call(signInStateManager.userModel!.idToken);
    if(response.failure != null){
      reportFailure(response.failure!);
      return changeToErrorState();
    }
    contacts = response.contacts!;
    changeToSuccessState();
  }

}