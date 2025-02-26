part of 'localnotifications_bloc.dart';

abstract class LocalnotificationsEvent extends Equatable {
  const LocalnotificationsEvent();

  @override
  List<Object> get props => [];
}

class LocalnotificationsEventNavigateToMessagesPageList extends LocalnotificationsEvent {}

class LocalnotificationsEventMessengerCountReceived extends LocalnotificationsEvent {
  final int unreadMessages;
  LocalnotificationsEventMessengerCountReceived(this.unreadMessages);

  @override
  List<Object> get props => [unreadMessages];
}

class LocalnotificationsEventRedirectToChatDetailScreen extends LocalnotificationsEvent {
  final chatId;
  LocalnotificationsEventRedirectToChatDetailScreen(this.chatId);

  @override
  List<Object> get props => [chatId];
}

class LocalnotificationsEventUpdateMessengerCountForeground extends LocalnotificationsEvent {}

class LocalnotificationsEventUserEnteredChatDetailScreen extends LocalnotificationsEvent {
  final String chatId;

  LocalnotificationsEventUserEnteredChatDetailScreen(this.chatId);

  @override
  List<Object> get props => [chatId];
}
// part of 'localnotifications_bloc.dart';

// abstract class LocalnotificationsEvent extends Equatable {
//   const LocalnotificationsEvent();

//   @override
//   List<Object> get props => [];
// }

// class LocalnotificationsEventMessengerCountReceived extends LocalnotificationsEvent {
//   final int unreadMessages;
//   LocalnotificationsEventMessengerCountReceived(this.unreadMessages) {
//     print('Event: LocalnotificationsEventMessengerCountReceived with unreadMessages = $unreadMessages');
//   }

//   @override
//   List<Object> get props => [unreadMessages];
// }
// class LocalnotificationsEventRedirectToChatDetailScreen extends LocalnotificationsEvent {
//   final chatId;
//   LocalnotificationsEventRedirectToChatDetailScreen(this.chatId) {
//     print('Event: LocalnotificationsEventRedirectToChatDetailScreen with chatId = $chatId');
//   }

//   @override
//   List<Object> get props => [chatId];
// }

// class LocalnotificationsEventUpdateMessengerCountForeground extends LocalnotificationsEvent {
//   LocalnotificationsEventUpdateMessengerCountForeground() {
//     print('Event: LocalnotificationsEventUpdateMessengerCountForeground');
//   }
// }

// class LocalnotificationsEventUserEnteredChatDetailScreen extends LocalnotificationsEvent {
//   final String chatId;

//   LocalnotificationsEventUserEnteredChatDetailScreen(this.chatId) {
//     print('Event: LocalnotificationsEventUserEnteredChatDetailScreen with chatId = $chatId');
//   }

//   @override
//   List<Object> get props => [chatId];
// }
