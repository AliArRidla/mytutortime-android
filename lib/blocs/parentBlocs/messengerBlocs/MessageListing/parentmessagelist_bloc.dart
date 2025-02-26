import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/services/firebase_service.dart';

part 'parentmessagelist_event.dart';
part 'parentmessagelist_state.dart';

class ParentmessagelistBloc
    extends Bloc<ParentmessagelistEvent, ParentmessagelistState> {
  final ParentRepository _parentRepository;
  final FirebaseService _firebaseService;
  final LocalnotificationsBloc _localnotificationsBloc;

  ParentmessagelistBloc(
      {required parentRepository,
      required firebaseService,
      required localnotificationsBloc})
      : _parentRepository = parentRepository,
        _firebaseService = firebaseService,
        _localnotificationsBloc = localnotificationsBloc,
        super(ParentmessagelistInitial()) {
    on<ParentmessagelistEvent>((event, emit) {
      // TODO: implement event handlerr
    });

    on<ParentmessagelistInitialEvent>((event, emit) => _loadChats(emit));
  }

  Future<void> _loadChats(Emitter<ParentmessagelistState> emit) async {
    emit(ParentmessagelistLoading());
    print('reached the _loadchats function in bloc parent');

    // print('hascode of localnotificationsBloc');
    // print(identityHashCode(_localnotificationsBloc));
    //call api to fetch all the chats/ available users

    var response = await _parentRepository.getChatableUsers();

    if (response['status'] == "failed") {
      emit(ParentmessagelistLoadingError(response['message']));
    } else {
      //  emit()
      List<dynamic> admins = [];
      List<dynamic> teachers = [];
      List<dynamic> allUsers = [];
      List<dynamic> firebaseChats = [];
      List<dynamic> allUsersAndChat = [];
      int totalUnreadMessages = 0;

      if (response['data']['admins'] != null) {
        admins = response['data']['admins'].toList();
      }

      if (response['data']['teachers'] != null) {
        teachers = response['data']['teachers'].toList();
      }

      // allUsers = admins + teachers;
      allUsers = teachers;
      // print('here are the chatable admins: ');
      // print(admins);

      // print('here are the chatable teachers');
      // print(teachers);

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
          _localnotificationsBloc.add(
              LocalnotificationsEventMessengerCountReceived(
                  totalUnreadMessages));
        }
        // print('the total number of chats found: ');
        // print(firebaseChats.length);
        // print(chatDataResponse);

        // print("=========================================");
        // print(allUsers);
        // print("=========================================");
        List<String> addedChatIdList = [];
        if (allUsers.length > 0) {
          // allUsers.forEach((user) {
          for (final user in allUsers) {
            Map<String, dynamic> newUserChat = {
              "chatableUser": user,
              "chat": {"lastMessageTimestamp": Timestamp.now(), "newChat": true}
            };

            // print(user);
            // print('this is the userrrrr ${user['id']}');
            for (final chatElement in firebaseChats) {
              // print('chat element');
              // print(chatElement);
              // if (chatElement['user1'] == user['id'] || chatElement['user2'] == user['id']) {
              if (chatElement['user2'] == user['id']) {
                // print('user ids are matching 77');
                // if (!addedChatIdList.contains(chatElement['chat_id'])) {
                newUserChat["chat"] = chatElement;
                addedChatIdList.add(chatElement['chat_id']);
                // }
                // print('chat is matching!!!##');
                // print(
                //     'chatElementuser: ${chatElement['user1']} and userId: ${user['id']}');
              }
            }
            // print('chat element');
            // print(firebaseChats);
            firebaseChats.forEach((chatElement) {
              if (chatElement['user1'] == user['id'] ||
                  chatElement['user2'] == user['id']) {
                newUserChat["chat"] = chatElement;
              }
            });
            allUsersAndChat.add(newUserChat);
          }
        } else {
          emit(ParentmessagelistLoadingError('no available users to chat'));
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

        // emit(ParentmessagelistLoaded(allUsers, firebaseChats, allUsersAndChat,
        //     chatDataResponse['current_user_local_id']));
        emit(ParentmessagelistLoaded(
            List<dynamic>.from(allUsers),
            List<dynamic>.from(firebaseChats),
            List<dynamic>.from(allUsersAndChat),
            chatDataResponse['current_user_local_id']));
      } else {
        emit(ParentmessagelistLoadingError('error connecting to chat server'));
      }
    }
  }
}
