part of 'accountsettings_bloc.dart';

abstract class AccountsettingsEvent extends Equatable {
  const AccountsettingsEvent();

  @override
  List<Object?> get props => [];
}

//initial event
class InitialAccount extends AccountsettingsEvent{}


class LogOutButton extends AccountsettingsEvent{}

class AccountInfoChanged extends AccountsettingsEvent{
  final String? oldEmail;
  final String? oldAddress;
  final String? oldPhone;

  final String? newEmail;
  final String? newAddress;
  final String? newPhone;
  final int? roleId;

  AccountInfoChanged(this.oldEmail,this.oldAddress,this.oldPhone, this.newEmail,this.newAddress, this.newPhone,this.roleId);

  @override 
  // List<Object> get props => [oldEmail,oldAddress,oldPhone,newEmail,newAddress,newPhone];
  List<Object?> get props => [oldEmail,oldAddress,oldPhone,newEmail,newAddress,newPhone,roleId];
}


class UpdateAccount extends AccountsettingsEvent{
  final String? newEmail;
  final String? newAddress;
  final String? newPhone;

  UpdateAccount(this.newEmail,this.newAddress, this.newPhone);

  List<Object?> get props => [newEmail,newAddress,newPhone];
}