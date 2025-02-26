part of 'admin_messenger_list_bloc.dart';

abstract class AdminMessengerListState extends Equatable {
  const AdminMessengerListState();

  @override
  List<Object> get props => [];
}

class AdminMessengerListInitial extends AdminMessengerListState {}

class AdminMessengerlistLoadingError extends AdminMessengerListState {
  final String errorMsg;

  AdminMessengerlistLoadingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class AdminMessengerListLoading extends AdminMessengerListState {}

class AdminMessengerListLoadingError extends AdminMessengerListState {
  final String errorMsg;

  AdminMessengerListLoadingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class AdminMessengerListLoaded extends AdminMessengerListState {
  final List<dynamic> users;
  final List<dynamic> firebaseChats;
  final List<dynamic> allUsersAndChat;
  final int currentUserId;

  AdminMessengerListLoaded(this.users, this.firebaseChats, this.allUsersAndChat, this.currentUserId);

  @override
  List<Object> get props => [users, firebaseChats, allUsersAndChat, currentUserId];
}
