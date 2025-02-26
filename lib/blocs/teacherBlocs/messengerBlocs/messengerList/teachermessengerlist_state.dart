part of 'teachermessengerlist_bloc.dart';

abstract class TeachermessengerlistState extends Equatable {
  const TeachermessengerlistState();
  
  @override
  List<Object> get props => [];
}

class TeachermessengerlistInitial extends TeachermessengerlistState {}

class TeachermessengerlistLoading extends TeachermessengerlistState {}

class TeachermessengerlistLoadingError extends TeachermessengerlistState{
  final String errorMsg;

  TeachermessengerlistLoadingError(this.errorMsg);
  
  @override
  List<Object> get props => [errorMsg];
}

class TeachermessengerlistLoaded extends TeachermessengerlistState{
   final List<dynamic> users;
  final List<dynamic> firebaseChats;
  final List<dynamic> allUsersAndChat;
  final int currentUserId;

  TeachermessengerlistLoaded(this.users, this.firebaseChats, this.allUsersAndChat, this.currentUserId);

  @override
  List<Object> get props => [users, firebaseChats, allUsersAndChat, currentUserId];
}