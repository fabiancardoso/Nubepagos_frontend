import 'package:equatable/equatable.dart';

abstract class SignInState extends Equatable{
  @override 
  List<Object> get props => []; 
}

class SignInInitialState extends SignInState{}

class SignInLoadingState extends SignInState{}

class SignInSuccessState extends SignInState{}

class SignInIsAuthenticated extends SignInState{
  String _authMethod;
  SignInIsAuthenticated(this._authMethod);
  String get authMethod => _authMethod;
}

class SignInIsUserDeletedState extends SignInState{}

class SignInIsUserNotFoundState extends SignInState{}