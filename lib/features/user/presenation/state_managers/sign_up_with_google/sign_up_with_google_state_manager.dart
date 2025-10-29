import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/core/states/field_states.dart';
import 'package:nubepagos/core/states/states.dart';
import 'package:nubepagos/core/utils/validators/validator.dart';
import 'package:nubepagos/features/user/domain/use_cases/google_sign_up_use_case.dart';

import '../../../../../core/responses/user_response.dart';
import '../../../../../core/utils/handle_failure.dart';
import '../../../../../pages/sign_up_in_progress/sign_up_in_progress.dart';
import '../../../data/models/user_model.dart';
import 'sign_up_with_google_state.dart';

class SignUpWithGoogleStateManager extends GetxController{
  UserModel? userModel;
  String cuil = "";
  FieldState cuilState = FieldIsOkState();
  GoogleSignUpUseCase googleSignUpUseCase;
  SignUpWithGoogleState state = SignUpWithGoogleInitialState();
  SignUpWithGoogleStateManager(this.googleSignUpUseCase);  


 

  Future<void> signUp(BuildContext context)async{
    _changeToLoadingState();
    
  
     Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUpInProgressPage()));
    UserResponse response = await googleSignUpUseCase.call(cuil);
    if(response.failure != null){
      reportFailure(response.failure!);
      changeToErrorState();
      return;
    }
    userModel = response.user;
  
    _changeToSignUpInProgressState();
  }

   bool isValidCuil(){
     changeCuilStateToFieldIsOkState();
    String? cuilFailedMessage = Validator.isValidCuil(cuil);
    if(cuilFailedMessage != null){
      changeCuilStateToFieldErrorState(cuilFailedMessage);
      return false;
    }
    changeCuilStateToFieldIsOkState();
    return true;
  }

  setCuil(String cuil){
    
 
    this.cuil = cuil;
    update();
  }


  _changeToLoadingState(){
    state = SignUpWithGoogleLoadingState();
    update();
  }

  _changeToSignUpInProgressState(){
    state = SignUpWithGoogleInProgessState();
    update();
  }

  changeToSuccessState(){
    state = SignUpWithGoogleSuccessState();
    update();
  }

  changeToErrorState(){
    state = SignUpWithGoogleErrorState();
    update();
  }
  changeCuilStateToFieldIsOkState(){
    cuilState = FieldIsOkState();
    update();
  }

  changeCuilStateToFieldErrorState(String message){
    cuilState = FieldErrorState(message);
    update();
  }
  changeToInitialState(){
    state = SignUpWithGoogleInitialState();
    update();
  }
}