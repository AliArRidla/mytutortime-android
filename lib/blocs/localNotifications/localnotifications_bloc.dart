import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'localnotifications_event.dart';
part 'localnotifications_state.dart';

class LocalnotificationsBloc
    extends Bloc<LocalnotificationsEvent, LocalnotificationsState> {
  LocalnotificationsBloc() : super(LocalnotificationsInitial()) {
    // print('LocalnotificationsBloc initialized');
    on<LocalnotificationsEvent>((event, emit) {
      // TODO: implement event handler
      print('Event received: $event');
    });

    on<LocalnotificationsEventMessengerCountReceived>((event, emit) {
      // print('Unread messages received: ${event.unreadMessages}');
      _updateMessengerUnreadNotifications(emit, event.unreadMessages);
    });

    on<LocalnotificationsEventRedirectToChatDetailScreen>((event, emit) {
      print('Redirecting to chat detail screen with chatId: ${event.chatId}');
      _redirectToChatDetailScreen(emit, event.chatId);
    });

    on<LocalnotificationsEventUpdateMessengerCountForeground>((event, emit) {
      // print('Updating messenger count foreground');
      // print("🚀 ~ emit" + emit.toString());
      _reloadChatListingPage(emit);
    });

    on<LocalnotificationsEventUserEnteredChatDetailScreen>((event, emit) {
      print('User entered chat detail screen with chatId: ${event.chatId}');
      _updateUsersCurrentChatScreenId(emit, event.chatId);
    });

    on<LocalnotificationsEventNavigateToMessagesPageList>((event, emit) {
      print('Navigating to MessagesPageList');
      _navigateToMessagesPageList(emit);
    });
  }

  Future<void> _navigateToMessagesPageList(
      Emitter<LocalnotificationsState> emit) async {
    emit(LocalnotificationsNavigateToMessagesPageList());
  }

  Future<void> _updateMessengerUnreadNotifications(
      Emitter<LocalnotificationsState> emit, int unreadMessages) async {
    // print('reached _updateMessengerUnreadNotifications in bloc');
    // print('total unread messages');
    print(unreadMessages);
    emit(LocalnotificationsUpdated(unreadMessages));
    // print('New unread messages count emitted: $unreadMessages');
  }

  Future<void> _redirectToChatDetailScreen(
      Emitter<LocalnotificationsState> emit, String chatId) async {
    // print('reached bloc _redirectToChatDetailScreen');
    emit(LocalnotificationsRedirectToChatDetailScreen(chatId));
  }

  Future<void> _reloadChatListingPage(
      Emitter<LocalnotificationsState> emit) async {
    // print("🚀 ~ emit _reloadChatListingPage:" + emit.toString());
    // print('reached bloc _reloadChatListingPage');
    emit(LocalnotificationsRefreshChatListingPage());
    // print('emitted LocalnotificationsRefreshChatListingPage');
  }

  Future<void> _updateUsersCurrentChatScreenId(
      Emitter<LocalnotificationsState> emit, chatId) async {
    emit(LocalnotificationsUpdateUsersCurrentChatScreenId(chatId));
    emit(LocalnotificationsRefreshState());
  }
}
