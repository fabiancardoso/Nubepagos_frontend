import "package:get/get.dart";
import "package:nubepagos/app_routes.dart";
import "package:nubepagos/core/utils/validators/validator.dart";
import "package:nubepagos/features/notifications/presentation/state_managers/get_fcm_token/get_fcm_token.dart";
import "package:nubepagos/features/user/domain/use_cases/google_auth_use_case.dart";
import "package:nubepagos/features/user/domain/use_cases/google_sign_out_use_case.dart";
import "package:nubepagos/features/user/domain/use_cases/google_verify_current_auth_state_use_case.dart";
import "package:nubepagos/features/user/domain/use_cases/sign_out_with_email_and_pass_use_case.dart";
import "package:nubepagos/features/user/domain/use_cases/signin_with_email_and_pass_use_case.dart";
import "package:nubepagos/features/user/domain/use_cases/verify_current_auth_state_email_pass_use_case.dart";
import "package:nubepagos/features/user/presenation/state_managers/sign_up/sign_up_state.dart";
import "package:nubepagos/features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart";
import "package:nubepagos/features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state.dart";
import "package:nubepagos/features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state_manager.dart";
import "../../../../../core/responses/user_response.dart";
import "../../../../../core/states/field_states.dart";
import "../../../../../core/utils/handle_failure.dart";
import "../../../data/models/user_model.dart";
import "sign_in_state.dart";

class SignInStateManager extends GetxController{
   UserModel? userModel;
   String email = "";
   String password = "";
   FieldState emailState = FieldIsOkState();
   FieldState passwordState = FieldIsOkState();
   SignUpStateManager signUpStateManager = Get.find();
   SignUpWithGoogleStateManager signUpWithGoogleStateManager = Get.find();
   SignInWithEmailAndPasswordUseCase signInWithEmailAndPasswordUseCase;
   VerifyCurrentAuthStateEmailPassUseCase verifyCurrentAuthStateEmailPassUseCase;
   SignOutWithEmailAndPassUseCase signOutWithEmailAndPassUseCase;
   GoogleSignOutUseCase googleSignOutUseCase;
   GoogleVerifyCurrentAuthStateUseCase googleVerifyCurrentAuthStateUseCase;
   GoogleAuthUseCase googleAuthUseCase;
   SignInState state = SignInInitialState();
   SignInStateManager(this.signInWithEmailAndPasswordUseCase,this.verifyCurrentAuthStateEmailPassUseCase,this.signOutWithEmailAndPassUseCase,this.googleSignOutUseCase,this.googleVerifyCurrentAuthStateUseCase,this.googleAuthUseCase);

   @override
  void onInit() async{
    super.onInit();
    changeToLoadingState();
    verifyCurrentAuthStateEmailPassUseCase.call().listen((userResponse)async{
      SignUpStateManager signUpStateManager = Get.find();
     SignUpWithGoogleStateManager signUpWithGoogleStateManager = Get.find();
     GetFcmTokenStateManager getFcmTokenStateManager = Get.find();
     await getFcmTokenStateManager.getFcmToken();
      if(userResponse.user == null){
       googleVerifyCurrentAuthStateUseCase.call().listen((googleUserResponse)async{
         
          if (signUpStateManager.state is! SignUpLoadingState && signUpWithGoogleStateManager.state
                    is! SignUpWithGoogleLoadingState && signUpWithGoogleStateManager.state
                    is! SignUpWithGoogleInProgessState) {
            if (googleUserResponse.user != null) {
             
                setUser(googleUserResponse.user!, "google");
                await getFcmTokenStateManager.saveFCMToken();
                Get.toNamed(Routes.HOME);
              } else {
            
                changeToInitialState();
                Get.toNamed(Routes.MAIN);
              }
          }

        
       });
       
        
      }else{
      setUser(userResponse.user!,"emailAndPass");
      await getFcmTokenStateManager.saveFCMToken();
      Get.toNamed(Routes.HOME);
      }
    });
    
    
  }


   setUser(UserModel userModel,String authMethod){
    this.userModel = userModel;
    changeToAuthenticatedState(authMethod);
   }
   
   setEmail(String email){
     this.email = email;
     update();
   }
   setPassword(String password){
    this.password = password;
    update();
   }

   Future<void> signInWithEmailAndPassword()async{
     if(!validateFields()){
       return;
     }
     changeToLoadingState();
      UserResponse response = await signInWithEmailAndPasswordUseCase.call(email,password);
      if(response.responseCode == 404){
        return changeToNotFoundState();
      }
      if(response.failure != null){
      reportFailure(response.failure!);
      return;
    }
    if(response.user != null) setUser(response.user!,"emailAndPass");
   }


  Future<void> signInWithGoogle()async{
    changeToLoadingState();
    UserResponse response = await googleAuthUseCase.call();
    if(response.failure != null){
      reportFailure(response.failure!);
      return;
    }
    if(response.user != null) setUser(response.user!,"google");

  }

   Future<void> signOut()async{
     if(state is SignInIsAuthenticated){
       String authMethod = (state as SignInIsAuthenticated).authMethod;
       switch(authMethod){
        case "emailAndPass": 
         _signOutWithEmailAndPass();
        break;
        case "google":
         _signOutWithGoogle();
         break;
       }
     }
   }

   Future<void> _signOutWithEmailAndPass() async {
    if (await signOutWithEmailAndPassUseCase.call()) {
      deleteUser();
    }
  }

  Future<void> _signOutWithGoogle()async{
     if (await googleSignOutUseCase.call()) {
      deleteUser();
    }
  }

   deleteUser(){
    userModel = null;
    changeToDeletedUserState();

   }

   changeToLoadingState(){
    state = SignInLoadingState();
    update();
   }

   changeToAuthenticatedState(String authMethod){
     state = SignInIsAuthenticated(authMethod);
     update();
   }

   changeToInitialState(){
    state = SignInInitialState();
    update();
   }

   changeToNotFoundState(){
    state = SignInIsUserNotFoundState();
    update();
   }

   changeToDeletedUserState(){
    state = SignInIsUserDeletedState();
    update();
   }

  changeEmailStateToFieldErrorState(String message){
    emailState = FieldErrorState(message);
    update();
  }

  changeEmailStateToFieldOkState(){
    emailState = FieldIsOkState();
    update();
  }
  
  
  changePasswordStateToErrorState(String message){
    passwordState = FieldErrorState(message);
    update();
  }

   changePasswordStateToOkState(){
    passwordState = FieldIsOkState();
    update();
  }


   bool validateFields(){
     changeEmailStateToFieldOkState();
     changePasswordStateToOkState();
     bool isValidForm = true;
     String? emailFailedMessage = Validator.isValidEmail(email);
     String? passwordFailedMessage = Validator.isValidPassword(password);
     if(emailFailedMessage != null){
      changeEmailStateToFieldErrorState(emailFailedMessage);
       isValidForm = false;
     }
     if(passwordFailedMessage != null){
      changePasswordStateToErrorState(passwordFailedMessage);
      isValidForm = false;
     }
     return isValidForm;
   }
}

