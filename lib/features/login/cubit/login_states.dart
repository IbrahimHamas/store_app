import 'package:flutter/foundation.dart';

abstract class LoginStates {}

class InitialState extends LoginStates {}

class LoadingState extends LoginStates {}

class SuccessState extends LoginStates {}

class FailureState extends LoginStates {
  final String message;

  FailureState({required this.message});
}
