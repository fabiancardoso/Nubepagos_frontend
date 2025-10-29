import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/core/states/field_states.dart';
import 'package:nubepagos/core/utils/validators/validator.dart';

import '../../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import '../../../features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart';
import '../../../widgets/LineText/LineText.dart';

class SignUpWithEmailForm extends StatefulWidget {
  const SignUpWithEmailForm({super.key,
   required this.width
  });
  final double width;
  @override
  State<SignUpWithEmailForm> createState() => _SignUpWithEmailFormState();
}

class _SignUpWithEmailFormState extends State<SignUpWithEmailForm> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _lastnameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  TextEditingController _confirmPassController = TextEditingController();
  TextEditingController _cuilController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final SignUpStateManager signUpStateManager = Get.find();
    final SignInStateManager signInStateManager = Get.find();
    return  GetBuilder<SignUpStateManager>(
      init: signUpStateManager,
      builder: (_) {
        return Column(
          spacing: 10,
                        children: [
                           LineText(
                             forceErrorText: signUpStateManager.nameState is FieldErrorState? (signUpStateManager.nameState as FieldErrorState).message : null,
                            labelText: "Name",
                            keyBoardType: TextInputType.name,
                            onChanged: (value){
                              signUpStateManager.setName(value);
                            }, controller: _nameController, icon: Icon(null), width: widget.width),
                           LineText(
                            forceErrorText: signUpStateManager.lastnameState is FieldErrorState? (signUpStateManager.lastnameState as FieldErrorState).message : null,
                            labelText: "Lastname",
                            keyBoardType: TextInputType.name,
                            onChanged: (value){
                              signUpStateManager.setLastname(value);
                            }, controller: _lastnameController, icon: Icon(null), width: widget.width),
                          LineText(
                            forceErrorText: signUpStateManager.emailState is FieldErrorState? (signUpStateManager.emailState as FieldErrorState).message : null,
                            labelText: "Email",
                            keyBoardType: TextInputType.emailAddress,
                            onChanged: (value){
                              signUpStateManager.setEmail(value);
                            }, controller: _emailController, icon: Icon(null), width: widget.width),
                          LineText(
                            forceErrorText:  signUpStateManager.passwordState is FieldErrorState? (signUpStateManager.passwordState as FieldErrorState).message : null,
                            labelText: "Password",
                            obscureText: true,
                            prefixIconVisible: true,
                            onChanged: (value){
                              signUpStateManager.setPassword(value);
                            }, controller: _passwordController, icon: Icon(null), width: widget.width),
                          LineText(
                            forceErrorText: signUpStateManager.confirmPasswordState is FieldErrorState? (signUpStateManager.confirmPasswordState as FieldErrorState).message : null,
                            labelText: "Confirm password",
                            obscureText: true,
                            prefixIconVisible: true,
                            onChanged: (value){
                              signUpStateManager.setConfirmPassword(value);
                            }, controller: _confirmPassController, icon: Icon(null), width: widget.width),
                          LineText(
                            forceErrorText:  signUpStateManager.cuilState is FieldErrorState? (signUpStateManager.cuilState as FieldErrorState).message : null,
                            labelText: "Cuil",
                            keyBoardType: TextInputType.number,
                            onChanged: (value){
                              signUpStateManager.setCuil(value);
                            }, controller: _cuilController, icon: Icon(null), width: widget.width),
                          
                         
                         
                        ],
                      );
      }
    );
  }
}


