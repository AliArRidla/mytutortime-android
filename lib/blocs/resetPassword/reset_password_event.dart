part of 'reset_password_bloc.dart';

abstract class ResetPasswordEvent extends Equatable {
  const ResetPasswordEvent();
  @override
  List<Object> get props => [];
}


//when form is validated and ready to be submitted
class UpdatePasswordEvent extends ResetPasswordEvent{
  final String oldPassword;
  final String newPassword;
  final String confirmNewPassword;

  UpdatePasswordEvent(this.oldPassword,this.newPassword,this.confirmNewPassword);

  @override 
  List<Object> get props => [oldPassword,confirmNewPassword,newPassword];
}


//for realtime form validation
class FieldsChangedEvent extends ResetPasswordEvent{
  final String oldPassword;
  final String newPassword;
  final String confirmNewPassword;

  FieldsChangedEvent(this.oldPassword,this.newPassword,this.confirmNewPassword);

  @override 
  List<Object> get props => [oldPassword,confirmNewPassword,newPassword];
}