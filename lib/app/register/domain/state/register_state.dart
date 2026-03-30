import 'package:equatable/equatable.dart';

abstract class RegisterState extends Equatable {
  const RegisterState();
}

class AuthInitialState extends RegisterState {
  @override
  List<Object?> get props => [];
}

class LoadingState extends RegisterState {
  @override
  List<Object?> get props => [];
}

class HideButtonState extends RegisterState {
  @override
  List<Object?> get props => [];
}

class ShowButtonState extends RegisterState {
  @override
  List<Object?> get props => [];
}

class RegisterSuccessState extends RegisterState {
  final String? message;
  const RegisterSuccessState({this.message});
  @override
  List<Object?> get props => [message];
}

class RegisterErrorState extends RegisterState {
  final String? errorMessage;
  const RegisterErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}