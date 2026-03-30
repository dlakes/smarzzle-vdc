import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();
}

class AuthInitialState extends AuthState {
  @override
  List<Object?> get props => [];
}

class IsFirstTimeState extends AuthState {
  @override
  List<Object?> get props => [];
}

class IsAuthenticatedState extends AuthState {
  @override
  List<Object?> get props => [];
}

class CompleteRegLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class CompleteRegSuccessState extends AuthState {
  final String? message;
  const CompleteRegSuccessState({this.message});
  @override
  List<Object?> get props => [message];
}

class CompleteRegErrorState extends AuthState {
  final String? errorMessage;
  const CompleteRegErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}

/// login state
class LoginLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class LoginSuccessState extends AuthState {
  final String? message;
  // final String userType;
  const LoginSuccessState({
    this.message,
    // required this.userType,
  });
  @override
  List<Object?> get props => [message];
}

class LoginErrorState extends AuthState {
  final String? errorMessage;
  const LoginErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}

class LoginUnverifiedUserState extends AuthState {
  final String email;
  final String password;
  final String phoneNumber;
  final String? message;
  const LoginUnverifiedUserState({
    required this.email,
    required this.password,
    required this.phoneNumber,
    this.message,
  });
  @override
  List<Object?> get props => [message];
}

class LogoutLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class LogoutSuccessState extends AuthState {
  final String? message;
  const LogoutSuccessState({this.message});
  @override
  List<Object?> get props => [message];
}

class LogoutErrorState extends AuthState {
  final String? errorMessage;
  const LogoutErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}

class VerifyPhoneLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class VerifyPhoneSuccessState extends AuthState {
  final String? message;
  const VerifyPhoneSuccessState({this.message});
  @override
  List<Object?> get props => [message];
}

class VerifyPhoneErrorState extends AuthState {
  final String? errorMessage;
  const VerifyPhoneErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}

class VerifyPhoneOtpLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class VerifyPhoneOtpSuccessState extends AuthState {
  final String? message;
  const VerifyPhoneOtpSuccessState({this.message});
  @override
  List<Object?> get props => [message];
}

class VerifyPhoneOtpErrorState extends AuthState {
  final String? errorMessage;
  const VerifyPhoneOtpErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}

class VerifyBVNLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class VerifyBVNSuccessState extends AuthState {
  final String? message;
  const VerifyBVNSuccessState({this.message});
  @override
  List<Object?> get props => [message];
}

class VerifyBVNErrorState extends AuthState {
  final String? errorMessage;
  const VerifyBVNErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}

///verifyBVN Otp state
class VerifyBVNOtpLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class VerifyBVNOtpSuccessState extends AuthState {
  final String? message;
  const VerifyBVNOtpSuccessState({this.message});
  @override
  List<Object?> get props => [message];
}

class VerifyBVNOtpErrorState extends AuthState {
  final String? errorMessage;
  const VerifyBVNOtpErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}

///sendOtp states
class SendOtpLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class SendOtpSuccessState extends AuthState {
  final String? message;
  const SendOtpSuccessState({this.message});
  @override
  List<Object?> get props => [message];
}

class SendOtpErrorState extends AuthState {
  final String? errorMessage;
  const SendOtpErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}

///forgotPassword states
class ForgotPasswordLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class ForgotPasswordSuccessState extends AuthState {
  final String? message;
  const ForgotPasswordSuccessState({this.message});
  @override
  List<Object?> get props => [message];
}

class ForgotPasswordErrorState extends AuthState {
  final String? errorMessage;
  const ForgotPasswordErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}

class ConfirmResetPasswordLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}

class ConfirmResetPasswordSuccessState extends AuthState {
  final String? message;
  const ConfirmResetPasswordSuccessState({this.message});
  @override
  List<Object?> get props => [message];
}

class ConfirmResetPasswordErrorState extends AuthState {
  final String? errorMessage;
  const ConfirmResetPasswordErrorState({this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}

class UpdatePasswordLoadingState extends AuthState {
  @override
  List<Object?> get props => [];
}