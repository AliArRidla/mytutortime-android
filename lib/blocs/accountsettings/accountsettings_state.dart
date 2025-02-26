part of 'accountsettings_bloc.dart';

abstract class AccountsettingsState extends Equatable {
  const AccountsettingsState();
  
  @override
  List<Object> get props => [];
}

class AccountsettingsInitial extends AccountsettingsState {}

class AccountsettingsLoading extends AccountsettingsState {}

// class AccountsettingsTeacher extends AccountsettingsState {

//   final User user;
//   final String childrenNames;

//   // AccountsettingsTeacher({required this.user});
//   AccountsettingsTeacher({required this.user, required this.childrenNames});
// }

// class AccountsettingsParent extends AccountsettingsState {
//   final User user;
//   final String childrenNames;
//   AccountsettingsParent({required this.user, required this.childrenNames});
// }


class AccountsettingsLoaded extends AccountsettingsState {
  final User user;
  final String childrenNames;
  AccountsettingsLoaded({required this.user, required this.childrenNames});

   @override 
  List<Object> get props => [user,childrenNames];
}


class AccountInfoEdited extends AccountsettingsState{
   final String newEmail;
  final String newAddress;
  final String newPhone;

  AccountInfoEdited(this.newEmail,this.newAddress, this.newPhone);

  @override 
  List<Object> get props => [newEmail,newAddress,newPhone];
}

class AccountInfoUpdate extends AccountsettingsState{}

class AccountInfoUpdateLoading extends AccountsettingsState{}

class AccountInfoUpdatedSuccess extends AccountsettingsState{}

class AccountInfoUpdateError extends AccountsettingsState{
  final String error;
  AccountInfoUpdateError(this.error);

  @override 
  List<Object> get props => [error];
}



class EnableUpdateButton extends AccountsettingsState{}

class DisableUpdateButton extends AccountsettingsState{
  final String error;
  DisableUpdateButton(this.error);

  @override
  List<Object> get props => [error];
}