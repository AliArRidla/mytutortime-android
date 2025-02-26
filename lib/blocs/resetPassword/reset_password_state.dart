part of 'reset_password_bloc.dart';

abstract class ResetPasswordState extends Equatable {
  const ResetPasswordState();
  
  @override
  List<Object> get props => [];
}

class ResetPasswordInitial extends ResetPasswordState {}

class ResetPasswordLoading extends ResetPasswordState {}

class ResetPasswordSuccessful extends ResetPasswordState{
  final String message;
  ResetPasswordSuccessful(this.message);
  
  @override 
  List<Object> get props => [message];
}

class ResetPasswordFailed extends ResetPasswordState{
  final String error;
  ResetPasswordFailed(this.error);

  @override 
  List<Object> get props => [error];
}


//for enabling/disabling the button
class EnableResetButton extends ResetPasswordState {}
class DisableResetButton extends ResetPasswordState {}

class InputError extends ResetPasswordState {
  final String errorMsg;
  InputError(this.errorMsg);

  @override 
  List<Object> get props => [errorMsg];
}
