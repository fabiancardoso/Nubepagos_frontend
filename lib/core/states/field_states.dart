import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class FieldState extends Equatable{
  @override 
  List<Object> get props => []; 
}

class FieldIsOkState extends FieldState{}


class FieldErrorState extends FieldState{
  final String message;
  FieldErrorState(this.message);
}

