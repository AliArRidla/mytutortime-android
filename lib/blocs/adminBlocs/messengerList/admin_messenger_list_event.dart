part of 'admin_messenger_list_bloc.dart';

abstract class AdminMessengerListEvent extends Equatable {
  const AdminMessengerListEvent();

  @override
  List<Object> get props => [];
}

class AdminMessengerListInitEvent extends AdminMessengerListEvent {}
