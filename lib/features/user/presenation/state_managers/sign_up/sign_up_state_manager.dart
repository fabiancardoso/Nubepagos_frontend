import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;
import 'package:nubepagos/core/states/field_states.dart';
import 'package:nubepagos/core/utils/validators/validator.dart';
import 'package:nubepagos/features/user/domain/use_cases/google_sign_up_use_case.dart';
import 'package:nubepagos/features/user/domain/use_cases/signup_with_email_and_pass_use_case.dart';
import '../../../../../core/responses/user_response.dart';
import '../../../../../core/utils/handle_failure.dart';
import '../../../../../pages/sign_up_in_progress/sign_up_in_progress.dart';
import '../../../domain/use_cases/google_auth_use_case.dart';
import 'sign_up_state.dart';
import '../../../data/models/user_model.dart';

class SignUpStateManager extends GetxController{
  SignUpWithEmailAndPassUseCase signUpWithEmailAndPassUseCase;
  FieldState emailState = FieldIsOkState();
  FieldState passwordState = FieldIsOkState();
  FieldState cuilState = FieldIsOkState();
  FieldState nameState = FieldIsOkState();
  FieldState lastnameState = FieldIsOkState();
  
   FieldState confirmPasswordState = FieldIsOkState();
  UserModel? userModel;
  String password = "";
  String confirmPassword = "";
  String email = "";
  String name = "";
  String lastname = "";
  String cuil = "";
  DateTime? dateOfBirth;
  SignUpState state = SignUpInitialState();
  SignUpStateManager(this.signUpWithEmailAndPassUseCase);

  setEmail(String email){
    this.email = email;
    update();
  }

  setPassword(String password){
    this.password = password;
    update();
  }

  setConfirmPassword(String password){
    confirmPassword = password;
    update();
  }

  setCuil(String cuil){
    this.cuil = cuil;
    update();
  }

  setDateOfBirth(DateTime? time){
    dateOfBirth = time;
    update();
  }
  
  setName(String name){
    this.name = name;
    update();
  }

  setLastname(String lastname){
   this.lastname = lastname;
   update();
  }
  Future<void> signUp(BuildContext context)async{
    _changeToLoadingState();
   
     Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUpInProgressPage()));
    UserModel user =UserModel(id: 0,email: email, name: name,lastname: lastname ,photoUrl: "", idToken: "", cuil: cuil, phone: "",password: password);
    UserResponse response = await signUpWithEmailAndPassUseCase.call(user);
    
    if(response.failure != null){
      reportFailure(response.failure!);
      changeToErrorState();
      return;
    }
    userModel = response.user;
    update();
  }
  

  _changeToLoadingState(){
    state = SignUpLoadingState();
    update();
  }

  changeToSuccessState(){
    state = SignUpSuccessState();
    update();
  }
  
  changeToValidationErrorState(){
    state = ValidationErrorState();
    update();
  }

  changeToErrorState(){
    state = SignUpErrorState();
    update();
  }

  changeEmailStateToFieldErrorState(String message){
    emailState = FieldErrorState(message);
    update();
  }
  
  changePasswordStateToErrorState(String message){
    passwordState = FieldErrorState(message);
    update();
  }

  changeConfirmPasswordStateToErrorState(String message){
    confirmPasswordState = FieldErrorState(message);
    update();
  }

   changeCuilStateToFieldErrorState(String message){
    cuilState = FieldErrorState(message);
    update();
  }

   changeNameStateToFieldErrorState(String message){
    nameState = FieldErrorState(message);
    update();
  }

   changeLastnameStateToFieldErrorState(String message){
    lastnameState = FieldErrorState(message);
    update();
  }

   changeEmailStateToFieldOkState(){
    emailState = FieldIsOkState();
    update();
  }
  
  changePasswordStateToOkState(){
    passwordState = FieldIsOkState();
    update();
  }

  changeConfirmPasswordStateToOkState(){
    confirmPasswordState = FieldIsOkState();
    update();
  }

   changeCuilStateToFieldOkState(){
    cuilState = FieldIsOkState();
    update();
  }

   changeNameStateToFieldOkState(){
    nameState = FieldIsOkState();
    update();
  }

   changeLastnameStateToFieldOkState(){
    lastnameState = FieldIsOkState();
    update();
  }
  
  bool isValidFields(){
    bool isValidForm = true;
    changeEmailStateToFieldOkState();
    changeNameStateToFieldOkState();
    changeLastnameStateToFieldOkState();
    changePasswordStateToOkState();
    changeConfirmPasswordStateToOkState();
    changeCuilStateToFieldOkState();
    String? emailFailedMessage = Validator.isValidEmail(email);
    String? cuilFailedMessage = Validator.isValidCuil(cuil);
    String? nameFailedMessage = Validator.isValidName(name);
    String? lastnameFailedMessage = Validator.isValidLastname(lastname);
    String? passwordFailedMessage = Validator.isValidPassword(password);
    if(emailFailedMessage != null){
      isValidForm = false;
      changeEmailStateToFieldErrorState(emailFailedMessage);
    }
  
    if(cuilFailedMessage != null){
      isValidForm = false;
      changeCuilStateToFieldErrorState(cuilFailedMessage);
    }
    if(nameFailedMessage != null){
      isValidForm = false;
      changeNameStateToFieldErrorState(nameFailedMessage);
    }
    if(lastnameFailedMessage != null){
      isValidForm = false;
      changeLastnameStateToFieldErrorState(lastnameFailedMessage);
    }
    if(passwordFailedMessage != null){
      changePasswordStateToErrorState(passwordFailedMessage);
      isValidForm = false;
    }
     if(password != confirmPassword){
      changeConfirmPasswordStateToErrorState("Las contraseñas no coinciden");
      isValidForm = false;
     }
     return isValidForm;
  }
 
  
}



myShowDialog(BuildContext context,Function() onPressDelete,String plarform,double leftPadding,double rightPadding){
  showDialog(context: context, builder: (context){
   return AlertDialog(
    icon: Icon(Icons.warning_sharp,
     color: Colors.indigoAccent,
    ),
    backgroundColor: const Color.fromARGB(255, 37, 38, 56),
     title: Text("¿Estás seguro que quieres eliminar tu cuenta?",
     textAlign: TextAlign.center,
      style: GoogleFonts.montserrat(
            color: Colors.white,
            fontWeight: FontWeight.bold
           ),
     ),
     content: SizedBox(
       child: Padding(
         padding: EdgeInsets.only(left: leftPadding,right: rightPadding ),
         child: Column(
          spacing: 15,
          children: [
            Text("Esta accion es permanente y no se puede deshacer. Perderás todos tus datos.",
             textAlign: TextAlign.center,
             style: GoogleFonts.montserrat(
              color: const Color.fromARGB(255, 172, 172, 172),
              fontSize: 14
             ),
            ),
            SizedBox(
              width: MediaQuery.sizeOf(context).width/1.14,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigoAccent
                )
                ,onPressed: (){
                onPressDelete();
              }, child: Text("Eliminar cuenta",
               style: GoogleFonts.montserrat(
                 color: Colors.white
               ),
              )),
            ),
            SizedBox(
              width: MediaQuery.sizeOf(context).width/1.14,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(48, 181, 186, 214)
                )
                ,onPressed: (){
                Navigator.pop(context);
              }, child: Text("Cancelar",
                style: GoogleFonts.montserrat(
              color: Colors.white
             ),
              )),
            ),
          ],
         ),
       ),
     ),
   );
  });
}