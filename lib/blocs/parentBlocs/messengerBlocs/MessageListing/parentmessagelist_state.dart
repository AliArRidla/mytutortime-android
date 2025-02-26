part of 'parentmessagelist_bloc.dart';

abstract class ParentmessagelistState extends Equatable {
  const ParentmessagelistState();

  @override
  List<Object> get props => [];
}

class ParentmessagelistInitial extends ParentmessagelistState {}

class ParentmessagelistLoading extends ParentmessagelistState {}

class ParentmessagelistLoadingError extends ParentmessagelistState {
  final errorMsg;

  ParentmessagelistLoadingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class ParentmessagelistLoaded extends ParentmessagelistState {
  final List<dynamic> users;
  final List<dynamic> firebaseChats;
  final List<dynamic> allUsersAndChat;
  final int currentUserId;

  ParentmessagelistLoaded(this.users, this.firebaseChats, this.allUsersAndChat, this.currentUserId);

  @override
  List<Object> get props => [users, firebaseChats, allUsersAndChat, currentUserId];
}
