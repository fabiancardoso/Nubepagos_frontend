import 'package:equatable/equatable.dart';

abstract class SignUpWithGoogleState extends Equatable{
  @override 
  List<Object> get props => []; 
}

class SignUpWithGoogleInitialState extends SignUpWithGoogleState{}

class SignUpWithGoogleLoadingState extends SignUpWithGoogleState{}

class SignUpWithGoogleInProgessState extends SignUpWithGoogleState{}

class SignUpWithGoogleSuccessState extends SignUpWithGoogleState{}

class SignUpWithGoogleErrorState extends SignUpWithGoogleState{}