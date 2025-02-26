part of 'localnotifications_bloc.dart';

abstract class LocalnotificationsState extends Equatable {
  const LocalnotificationsState();

  @override
  List<Object> get props => [];
}

class LocalnotificationsInitial extends LocalnotificationsState {}

class LocalnotificationsUpdated extends LocalnotificationsState {
  final int unreadMessages;

  LocalnotificationsUpdated(this.unreadMessages);
  @override
  List<Object> get props => [unreadMessages];
}

class LocalnotificationsNavigateToMessagesPageList extends LocalnotificationsState {}

class LocalnotificationsRedirectToChatDetailScreen extends LocalnotificationsState {
  final String chatId;
  LocalnotificationsRedirectToChatDetailScreen(this.chatId);

  @override
  List<Object> get props => [chatId];
}

class LocalnotificationsRefreshChatListingPage extends LocalnotificationsState {}

class LocalnotificationsUpdateUsersCurrentChatScreenId extends LocalnotificationsState {
  final String chatId;

  LocalnotificationsUpdateUsersCurrentChatScreenId(this.chatId);
}

class LocalnotificationsRefreshState extends LocalnotificationsState {}
