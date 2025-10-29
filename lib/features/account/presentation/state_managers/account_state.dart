import 'package:equatable/equatable.dart';

abstract class AccountState extends Equatable{
  @override 
  List<Object> get props => []; 
}

class AccountInitialState extends AccountState{}

class AccountLoadingState extends AccountState{}

class AccountSuccessState extends AccountState{}


class AccountFailureState extends AccountState{}