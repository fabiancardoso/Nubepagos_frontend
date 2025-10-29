import 'package:equatable/equatable.dart';

abstract class AppState extends Equatable{
  @override 
  List<Object> get props => []; 
}

class InitialState extends AppState{}

class LoadingState extends AppState{}

class SuccessState extends AppState{}

class ErrorState extends AppState{}