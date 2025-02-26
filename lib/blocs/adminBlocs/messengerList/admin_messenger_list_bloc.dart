import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/services/firebase_service.dart';

part 'admin_messenger_list_event.dart';
part 'admin_messenger_list_state.dart';

class AdminMessengerListBloc extends Bloc<AdminMessengerListEvent, AdminMessengerListState> {
  final FirebaseService _firebaseService;
  final LocalnotificationsBloc _localnotificationsBloc;

  AdminMessengerListBloc({required firebaseService, required localnotificationsBloc})
      : _firebaseService = firebaseService,
        _localnotificationsBloc = localnotificationsBloc,
        super(AdminMessengerListInitial()) {
    on<AdminMessengerListEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<AdminMessengerListInitEvent>((event, emit) => _loadChats(emit));
  }

  Future<void> _loadChats(Emitter<AdminMessengerListState> emit) async {
    emit(AdminMessengerListLoading());
    // print('reached the _loadchats function in bloc');
    //call api to fetch all the chats/ available users

    // var response = await _teacherRepository.getChatableUsers();

    // if (response['status'] == "failed") {
    //   emit(AdminMessengerListLoadingError(response['message']));
    // } else {
    //  emit()
    // List<dynamic> admins = [];
    // List<dynamic> teachers = [];
    List<dynamic> parents = [];
    List<dynamic> allUsers = [];
    List<dynamic> firebaseChats = [];
    List<dynamic> allUsersAndChat = [];
    int totalUnreadMessages = 0;
    allUsers = parents;

    // print('here are the chatable admins: ');
    // print(admins);

    // print('here are the chatable parents');
    // print(parents);

    // print('all combined chatable users:');

    // print(allUsers);

    dynamic fbuser = _firebaseService.firebaseGetCurrentUSer();

    if (fbuser != null) {
      // print('fbuser is obtained');
      // print(fbuser);
      // print('fbuser uid is: ');
      // print(fbuser['uid']);

      var chatDataResponse = await _firebaseService.getCurrentUserChats();
      // print('chatdatamessage is ready!');

      if (chatDataResponse['data'] != null) {
        firebaseChats = chatDataResponse['data'].toList();
        totalUnreadMessages = chatDataResponse['totalUnreadMessages'];
        _localnotificationsBloc.add(LocalnotificationsEventMessengerCountReceived(totalUnreadMessages));
      }
      // print('the total number of chats found: ');
      if (firebaseChats.length > 0) {
        firebaseChats.forEach((chatElement) {
          // if (chatElement['user1'] == user['id'] || chatElement['user2'] == user['id']) {
          // "chatableUser": {"first_name": chatElement['user1'], "user_id": chatElement['user1']},
          // newUserChat["chat"] = chatElement;

          Map<String, dynamic> newUserChat = {
            "chatableUser": {"first_name": chatElement['user1'], "user_id": chatElement['user1']},
            "chat": chatElement
          };

          // }
          allUsersAndChat.add(newUserChat);
        });
      }

      // print('all users chats!!!!');
      // print(allUsersAndChat);

      allUsersAndChat.sort((a, b) {
        Timestamp lastMessageDateTimeRawA = a['chat']['lastMessageTimestamp'];
        DateTime lastMessageDateTimeA = lastMessageDateTimeRawA.toDate();
        // DateTime lastMessageDateTimeA = t.toDate();
        // DateTime lastMessageDateTimeA = DateTime.parse(a.lastMessageTimestamp);
        Timestamp lastMessageDateTimeRawB = b['chat']['lastMessageTimestamp'];

        DateTime lastMessageDateTimeB = lastMessageDateTimeRawB.toDate();
        // Timestamp lastMessageDateTimeB = a['lastMessageTimestamp'];

        return -lastMessageDateTimeA.compareTo(lastMessageDateTimeB);
      });

      emit(AdminMessengerListLoaded(allUsers, firebaseChats, allUsersAndChat, chatDataResponse['current_user_local_id']));
    } else {
      emit(AdminMessengerListLoadingError('error connecting to chat server'));
    }
    // }
  }
}
