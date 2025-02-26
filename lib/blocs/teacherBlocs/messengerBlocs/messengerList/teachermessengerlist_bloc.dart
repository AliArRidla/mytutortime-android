import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/services/firebase_service.dart';

part 'teachermessengerlist_event.dart';
part 'teachermessengerlist_state.dart';

class TeachermessengerlistBloc
    extends Bloc<TeachermessengerlistEvent, TeachermessengerlistState> {
  final TeacherRepository _teacherRepository;
  final FirebaseService _firebaseService;
  final LocalnotificationsBloc _localnotificationsBloc;

  TeachermessengerlistBloc(
      {required teacherRepository,
      required firebaseService,
      required localnotificationsBloc})
      : _teacherRepository = teacherRepository,
        _firebaseService = firebaseService,
        _localnotificationsBloc = localnotificationsBloc,
        super(TeachermessengerlistInitial()) {
    on<TeachermessengerlistEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<TeachermessengerlistInitEvent>((event, emit) => _loadChats(emit));
  }

  Future<void> _loadChats(Emitter<TeachermessengerlistState> emit) async {
    emit(TeachermessengerlistLoading());
    // print('reached the _loadchats function in bloc teacher');
    //call api to fetch all the chats/ available users

    var response = await _teacherRepository.getChatableUsers();

    if (response['status'] == "failed") {
      emit(TeachermessengerlistLoadingError(response['message']));
    } else {
      //  emit()
      // List<dynamic> admins = [];
      // List<dynamic> teachers = [];
      List<dynamic> parents = [];
      List<dynamic> allUsers = [];
      List<dynamic> firebaseChats = [];
      List<dynamic> allUsersAndChat = [];
      int totalUnreadMessages = 0;

      // if (response['data']['admins'] != null) {
      //   admins = response['data']['admins'].toList();
      // }
      // response['data'] = [];

      if (response['data'] == null) {
        parents = [];
      } else if (response['data']['parents'] != null) {
        parents = response['data']['parents'].toList();
      }

      // allUsers = admins + teachers;
      allUsers = parents;

      // // print('here are the chatable admins: ');
      // // print(admins);

      // print('here are the chatable parents');
      // // print(parents);

      // print('all combined chatable users:');

      // // print(allUsers);

      dynamic fbuser = _firebaseService.firebaseGetCurrentUSer();

      if (fbuser != null) {
        // print('fbuser is obtained');
        // // print(fbuser);
        // print('fbuser uid is: ');
        // // print(fbuser['uid']);

        var chatDataResponse = await _firebaseService.getCurrentUserChats();
        // print('chatdatamessage is ready!');

        if (chatDataResponse['data'] != null) {
          firebaseChats = chatDataResponse['data'].toList();
          totalUnreadMessages = chatDataResponse['totalUnreadMessages'];
          _localnotificationsBloc.add(
              LocalnotificationsEventMessengerCountReceived(
                  totalUnreadMessages));
        }
        // // print('the total number of chats found: ');
        // // print(firebaseChats.length);
        // // print(chatDataResponse);

        if (allUsers.length > 0) {
          allUsers.forEach((user) {
            // Map<String, dynamic> newUserChat = {"chatableUser": user, "chat": ""};

            Map<String, dynamic> newUserChat = {
              "chatableUser": user,
              "chat": {"lastMessageTimestamp": Timestamp.now(), "newChat": true}
            };

            firebaseChats.forEach((chatElement) {
              if (chatElement['user1'] == user['id'] ||
                  chatElement['user2'] == user['id']) {
                newUserChat["chat"] = chatElement;
              }
            });
            allUsersAndChat.add(newUserChat);
          });
        } else {
          emit(TeachermessengerlistLoadingError('no available users to chat'));
        }

        // print('all users chats!!!!');
        // // print(allUsersAndChat);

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

        emit(TeachermessengerlistLoaded(allUsers, firebaseChats,
            allUsersAndChat, chatDataResponse['current_user_local_id']));
      } else {
        emit(TeachermessengerlistLoadingError(
            'error connecting to chat server'));
      }
    }
  }
}
