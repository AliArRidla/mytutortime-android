import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/bottomNavigation/teacherbottomnavigation_bloc.dart';
import 'package:mytutortime/custom_var.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:mytutortime/repositories/fcm_repository.dart';
// import 'package:mytutortime/screens/parent/attendance.dart';
import 'package:mytutortime/screens/parent/calendar.dart';
import 'package:mytutortime/screens/teacher/messenger/teacher_messenger.dart';
import 'package:mytutortime/screens/teacher/noticeBoard/notice_board_listing.dart';
import 'package:mytutortime/screens/teacher/photoAlbum/teacher_photo_album.dart';
import 'package:mytutortime/screens/teacher/teacher_activity_feed.dart';
import 'package:mytutortime/screens/teacher/teacher_attendance.dart';
import 'package:mytutortime/screens/teacher/teacher_drawer_menu.dart';
import 'package:mytutortime/screens/teacher/teacher_home.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/services/firebase_service.dart';
// import 'package:mytutortime/screens/parent/message.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class TeacherBottomNavigation extends StatefulWidget {
  // const TeacherBottomNavigation({required Key key}) : super(key: key);

  @override
  _TeacherBottomNavigationState createState() =>
      _TeacherBottomNavigationState();
}

class _TeacherBottomNavigationState extends State<TeacherBottomNavigation> {
  int _currentIndex = 0;

  GlobalKey<_TeacherBottomNavigationState> globalTeacherBottomNavigationKey =
      new GlobalKey(debugLabel: 'globalTeacherBottomNavigationKey');

  // final GlobalKey<_TeacherBottomNavigationState> _globalTeacherBottomNavigationKey = GlobalKey<_TeacherBottomNavigationState>();

  // GlobalKey<MyState> _myKey = GlobalKey();
//  var GlobalKey<ScaffoldState> _scaffoldKey =
  // new GlobalKey<ScaffoldState>(); // ADD THIS LINE

  var _scaffoldKey = new GlobalKey<ScaffoldState>();

  FcmRepository _fcmRepository = FcmRepository();
  AuthenticationRepository _authenticationRepository =
      AuthenticationRepository();

  TeacherbottomnavigationBloc _teacherbottomnavigationBloc =
      TeacherbottomnavigationBloc();

  List<Widget> _children = [];

  bool navigatingFromShortcut = false;

  String pageToOpenInDrawer = '';

  final FirebaseService _firebaseService = FirebaseService();

  final LocalnotificationsBloc localnotificationsBloc =
      LocalnotificationsBloc();
  int messengerNotificationcount = 0;

  String userCurrentlyOnChatScreenWithId = '';

  // final List<Widget> _children = [
  //   TeacherHome(),
  //   TeacherAttendance(),
  //   TeacherActivityFeed(),
  //   // CalendarPage(),
  //   TeacherMessengerList()

  //   // CalendarPage(),
  //   // AttendancePage(),
  //   // MessagesPage()
  // ];

  onTabTapped(int index) {
    print("index nya berapa " + index.toString());
    if (index == 4) {
      // Scaffold.of(context).openDrawer();
      //  setState(() {
      //   _currentIndex = index;
      // });
      // print('working!!!');
      // print('check the screen size for the current device');
      // print(MediaQuery.of(context).size.width);
      _scaffoldKey.currentState!.openEndDrawer();
      // Scaffold.of(context).openEndDrawer();
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  void initState() {
    // _authenticationRepository.postTokenFcm(fcmToken);
    // TODO: implement initState
    super.initState();

    print('logged in user is a teacher and we can call FCM token now');
    _children = [
      BlocProvider.value(
        value: _teacherbottomnavigationBloc,
        child: TeacherHome(),
      ),
      BlocProvider.value(
        value: _teacherbottomnavigationBloc,
        child: TeacherAttendance(),
      ),
      BlocProvider.value(
        value: _teacherbottomnavigationBloc,
        child: TeacherActivityFeed(),
      ),
      MultiBlocProvider(
        providers: [
          BlocProvider.value(
            value: _teacherbottomnavigationBloc,
          ),
          BlocProvider.value(
            value: localnotificationsBloc,
          ),
        ],
        child: TeacherMessengerList(),
      ),
      // CalendarPage(),
      // CalendarPage(),
      // AttendancePage(),
    ];

    _onMessageOpenedApp();
    _onMessageListenForeground();
    // _initializeLocalNotifications();

    _fcmToken();
  }

  _fcmToken() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? oldToken = prefs.getString('fcmToken');

      String? newToken = await FirebaseMessaging.instance.getToken();
      if (newToken != null) {
        bool exist = await _firebaseService.checkIfTokenExists(newToken);

        if (oldToken != newToken) {
          if (oldToken != null) {
            await _authenticationRepository.updateTokenFcm(newToken, oldToken);
            if (!exist) {
              await _firebaseService.storeFCMToken(newToken);
              print("from init state does not exist: $newToken");
            }
          } else if (!exist) {
            await _authenticationRepository.addTokenFcm(newToken);
            await _firebaseService.storeFCMToken(newToken);
            print("from init state exist: $newToken");
          }
        }

        await prefs.setString('fcmToken', newToken);
      }

      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? oldToken = prefs.getString('fcmToken');

        bool exist = await _firebaseService.checkIfTokenExists(newToken);

        if (oldToken != newToken && !exist) {
          if (oldToken != null) {
            await _authenticationRepository.updateTokenFcm(newToken, oldToken);
          } else {
            await _authenticationRepository.addTokenFcm(newToken);
          }
          // await _firebaseService.storeFCMToken(newToken);
          print("from refresh token: $newToken");
        }

        await prefs.setString('fcmToken', newToken);
      });
    } catch (e) {
      print('Error retrieving FCM token: $e');
    }
  }

  //when notification is clicked from the tray and the app is opened
  void _onMessageOpenedApp() {
    // print('Listening for notifications opened from the background...');
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;

      // Check the type of message in data payload
      if (message.data['type'] == "text") {
        // Navigate to chat detail if notification type is text message
        localnotificationsBloc
            .add(LocalnotificationsEventUpdateMessengerCountForeground());
            localnotificationsBloc.add(LocalnotificationsEventNavigateToMessagesPageList());
      } else if (message.data['type'] == "file") {
        // Navigate to chat detail and open the file URL if type is file
        localnotificationsBloc
            .add(LocalnotificationsEventUpdateMessengerCountForeground());
            localnotificationsBloc.add(LocalnotificationsEventNavigateToMessagesPageList());
        final fileUrl = message.data['fileUrl'];
        if (fileUrl != null && fileUrl.isNotEmpty) {
          // Open file URL using url_launcher
          launchUrl(Uri.parse(fileUrl));
        }
        // print(
        //     'Notification opened from background: File message, opening file URL');
      } else if (message.data['type'] == "img") {
        // Navigate to chat detail and open the image URL if type is image
        // localnotificationsBloc.add(
        //     LocalnotificationsEventRedirectToChatDetailScreen(
        //         message.data['chatId']));
        localnotificationsBloc.add(LocalnotificationsEventNavigateToMessagesPageList());
        final imageUrl = message.data['imgUrl'];
        if (imageUrl != null && imageUrl.isNotEmpty) {
          // Open image URL using url_launcher
          launchUrl(Uri.parse(
              imageUrl)); // Optionally display image with Image widget
        }
        // print(
        //     'Notification opened from background: Image message, opening image URL');
      }
    });
  }

  void _onMessageListenForeground() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // print('Foreground notification received');

      // Check the type of message in data payload
      if (message.data['type'] == "text") {
        // Navigate to chat detail if notification type is text message
        // ParentmessagelistLoaded
        localnotificationsBloc
            .add(LocalnotificationsEventUpdateMessengerCountForeground());
            // localnotificationsBloc.add(LocalnotificationsEventNavigateToMessagesPageList());
        // localnotificationsBloc.add(LocalnotificationsEventNavigateToMessagesPageList());
        // LocalnotificationsEventUpdateMessengerCountForeground
        // localnotificationsBloc.add(
        //     LocalnotificationsEventRedirectToChatDetailScreen(
        //         message.data['chatId']));
        // print(
        //     'Foreground notification: Text message, navigating to chat detail');
      } else if (message.data['type'] == "file") {
        // Open the file URL if type is file
        final fileUrl = message.data['fileUrl'];
        if (fileUrl != null && fileUrl.isNotEmpty) {
          // Open file URL using url_launcher
          launchUrl(Uri.parse(fileUrl));
        }
       localnotificationsBloc
            .add(LocalnotificationsEventUpdateMessengerCountForeground());
            // localnotificationsBloc.add(LocalnotificationsEventNavigateToMessagesPageList());
        // print('Foreground notification: File message, opening file URL');
      } else if (message.data['type'] == "img") {
        // Open the image URL if type is image
        final imageUrl = message.data['imageUrl'];
        if (imageUrl != null && imageUrl.isNotEmpty) {
          // Open image URL using url_launcher
          launchUrl(Uri.parse(
              imageUrl)); // Optionally display image with Image widget
        }
       localnotificationsBloc
            .add(LocalnotificationsEventUpdateMessengerCountForeground());
            // localnotificationsBloc.add(LocalnotificationsEventNavigateToMessagesPageList());
        // print('Foreground notification: Image message, opening image URL');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: _teacherbottomnavigationBloc,
        ),
        BlocProvider.value(
          value: localnotificationsBloc,
        ),
      ],
      child: BlocListener<LocalnotificationsBloc, LocalnotificationsState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is LocalnotificationsNavigateToMessagesPageList) {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (context) => MessagesPageParent()),
            // );
            onTabTapped(3);
          }

          if (state is LocalnotificationsUpdated) {
            print('local notifications updated for teacherrr');
            BlocProvider.of<TeacherbottomnavigationBloc>(context).add(
                TeacherbottomnavigationUpdateNotificationCount(
                    state.unreadMessages));
          }

          if (state is LocalnotificationsUpdateUsersCurrentChatScreenId) {
            print(
                'BottomNavigation: LocalnotificationsUpdateUsersCurrentChatScreenId emittted');
            userCurrentlyOnChatScreenWithId = state.chatId;
          }
        },
        child: BlocListener<TeacherbottomnavigationBloc,
            TeacherbottomnavigationState>(listener: (context, state) {
          print('state is updated ' + state.toString());
          // TODO: implement listener          

          if (state is TeacherbottomnavigationCreateFeedTriggered) {
            print('state is updated');
            this.onTabTapped(2);
          }

          if (state is TeacherbottomnavigationCreateAlbumTriggered) {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      TeacherPhotoAlbum(triggerCreateAlbum: true)),
              // builder: (context) => UpdateAccountSuccessful()),
            );
            // );
          }

          if (state is TeacherbottomnavigationCreateNoticeTriggered) {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      TeacherNoticeBoardListing(triggerCreateNotice: true)),
              // builder: (context) => UpdateAccountSuccessful()),
            );
          }

          if (state is TeacherbottomnavigationUpdateNotificationsCount) {
            messengerNotificationcount = state.messengerCount;
          }
        }, child: BlocBuilder<TeacherbottomnavigationBloc,
            TeacherbottomnavigationState>(
          builder: (context, state) {
            return Scaffold(
              endDrawer: TeacherDrawerMenu(pageToOpenInDrawer),
              key: _scaffoldKey,
              body: IndexedStack(
                index: _currentIndex,
                children: _children,
              ),
              bottomNavigationBar: BottomNavigationBar(
                // key: _globalTeacherBottomNavigationKey,
                onTap: onTabTapped,
                currentIndex: _currentIndex,
                selectedItemColor: Color(0XFFEC1C24),
                unselectedItemColor: Color(0XFFC1C1C1),
                unselectedFontSize: 1.2 * SizeConfig.textMultiplier,
                selectedFontSize: 1.5 * SizeConfig.textMultiplier,
                items: [
                  BottomNavigationBarItem(
                      icon: new Icon(
                        TutorTimeIcons.icons_home,
                        // color: Color(0XFF1B6279),
                      ),
                      label: 'Home'),
                  BottomNavigationBarItem(
                      icon: new Icon(Icons.list_outlined
                          // color: Color(0XFF1B6279),
                          ),
                      label: 'Attendance'),
                  BottomNavigationBarItem(
                      icon: const Icon(
                        Icons.feed,
                        // color: Color(0XFF1B6279),
                      ),
                      label: 'Activity Feed'),
                  // BottomNavigationBarItem(
                  //     icon: new Icon(
                  //       TutorTimeIcons.icons_message,
                  //       // color: Color(0XFF1B6279),
                  //     ),
                  //     label: 'Messenger'),
                  BottomNavigationBarItem(
                      icon: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 10, left: 12, right: 12),
                            child: const Icon(
                                    TutorTimeIcons.icons_message,
                              // Icons.message_sharp
                                // color: Color(0XFF1B6279),
                                ),
                          ),
                          messengerNotificationcount > 0
                              ? Positioned(
                                  top: -12,
                                  right: 0,
                                  child: Container(
                                    width: 2.5 * SizeConfig.widthMultiplier,
                                    height: 4.2 * SizeConfig.heightMultiplier,
                                    padding: EdgeInsets.all(2.0),
                                    decoration: new BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        messengerNotificationcount.toString(),
                                        style: TextStyle(
                                            fontSize:
                                                SizeConfig.textMultiplier * 1.3,
                                            color: Colors.white,
                                            overflow: TextOverflow.ellipsis,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ))
                              : SizedBox(),
                        ],
                      ),
                      label: 'Messenger'),
                  BottomNavigationBarItem(
                      icon: new Icon(TutorTimeIcons.icons_hamburger_menu),
                      label: 'Menu')
                  // BottomNavigationBarItem(
                  //     icon: new Icon(Icons.messenger_sharp
                  //         // color: Color(0XFF1B6279),
                  //         ),
                  //     label: 'Messenger'),
                  // BottomNavigationBarItem(
                  //     icon: new Icon(Icons.menu
                  //         // color: Color(0XFF1B6279),
                  //         ),
                  //     label: ''),
                ],
              ),
            );
          },
        )),
      ),
    );
  }
}
