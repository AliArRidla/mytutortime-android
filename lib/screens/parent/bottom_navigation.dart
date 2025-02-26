import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/custom_var.dart';
import 'package:mytutortime/models/user.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:mytutortime/repositories/fcm_repository.dart';
import 'package:mytutortime/screens/parent/attendance.dart';
import 'package:mytutortime/screens/parent/calendar.dart';
import 'package:mytutortime/screens/parent/drawer_menu.dart';
import 'package:mytutortime/screens/parent/home.dart';
import 'package:mytutortime/screens/parent/messenger/message.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:mytutortime/size_config.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class BottomNavigation extends StatefulWidget {
  @override
  _BottomNavigationState createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _currentIndex = 0;
//  var GlobalKey<ScaffoldState> _scaffoldKey =
  // new GlobalKey<ScaffoldState>(); // ADD THIS LINE
  List<Widget> _children = [];

  var _scaffoldKey = new GlobalKey<ScaffoldState>();

  final LocalnotificationsBloc localnotificationsBloc =
      LocalnotificationsBloc();
  int messengerNotificationcount = 0;

  final FirebaseService _firebaseService = FirebaseService();

  AuthenticationRepository _authenticationRepository =
      AuthenticationRepository();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  final AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel', // id
      'High Importance Notifications'
          'This channel is used for important notifications.', // description
      importance: Importance.max);
  String userCurrentlyOnChatScreenWithId = '';

  onTabTapped(int index) {
    print("index nya berapa " + index.toString());
    if (index == 4) {
      // Scaffold.of(context).openDrawer();
      // // print('working!!!');
      _scaffoldKey.currentState!.openEndDrawer();

    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // print('bottom navigationbar localnotificationsBloc hashcode is: ');
    // print(identityHashCode(localnotificationsBloc));
    this._children = [
      ParentHome(),
      CalendarPage(),
      AttendancePage(),
      BlocProvider.value(
        value: localnotificationsBloc,
        child: MessagesPageParent(),
      )
    ];
    _fcmToken();
    // waiting();
    _onMessageOpenedApp();
    _onMessageListenForeground();
    _initializeLocalNotifications();
  }

  //IOS
  void onDidReceiveLocalNotification(
      int? id, String? title, String? body, String? payload) async {
    // display a dialog with the notification details, tap ok to go to another page
    showDialog(
      context: context,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: Text(title!),
        content: Text(body!),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            child: Text('Ok'),
            onPressed: () async {
              // Navigator.of(context, rootNavigator: true).pop();
              // await Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => SecondScreen(payload),
              //   ),
              // );
            },
          )
        ],
      ),
    );
  }

  // Future<void> waiting() async {
  //   await _initializeLocalNotifications();
  //   print("waiting....");
  //   _onMessageListenForeground();
  // }

  Future<void> onSelectNotification(String? payload) async {
    // this.build(context);
    if (payload != null) {
      // debugPrint('notification payload: ' + payload);
      // // print(payload);
    }
  }

  _initializeLocalNotifications() async {
    final AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    final IOSInitializationSettings initializationSettingsIOS =
        IOSInitializationSettings(
            onDidReceiveLocalNotification: onDidReceiveLocalNotification);
    final InitializationSettings initializationSettings =
        InitializationSettings(
            android: initializationSettingsAndroid,
            iOS: initializationSettingsIOS);
    flutterLocalNotificationsPlugin.initialize(initializationSettings,
        onSelectNotification: onSelectNotification);

    final NotificationAppLaunchDetails? notificationAppLaunchDetails =
        await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();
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
  void dispose() {
    localnotificationsBloc.close();
    super.dispose();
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

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: localnotificationsBloc,
      child: BlocListener<LocalnotificationsBloc, LocalnotificationsState>(
        listener: (context, state) {
          // print('BottomNavigation: listener called' + state.toString());
          if (state is LocalnotificationsNavigateToMessagesPageList) {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (context) => MessagesPageParent()),
            // );
             onTabTapped(3);
          }
          // TODO: implement listener
          if (state is LocalnotificationsUpdated) {
            messengerNotificationcount = state.unreadMessages;
          }

          if (state is LocalnotificationsUpdateUsersCurrentChatScreenId) {
            // // print(
            //     'BottomNavigation: LocalnotificationsUpdateUsersCurrentChatScreenId emittted');
            userCurrentlyOnChatScreenWithId = state.chatId;
          }
        },
        child: BlocBuilder<LocalnotificationsBloc, LocalnotificationsState>(
          builder: (context, state) {
            return BlocBuilder<PreferencesBloc, PreferencesState>(
              builder: (context, state) {
                // print(_scaffoldKey);
                return Scaffold(                  
                  endDrawer: DrawerMenu(),
                  key: _scaffoldKey,
                  body: IndexedStack(
                    index: _currentIndex,
                    children: _children,
                  ),
                  bottomNavigationBar: BottomNavigationBar(
                    onTap: onTabTapped,
                    currentIndex: _currentIndex,
                    selectedItemColor: Color(0XFFEC1C24),
                    unselectedItemColor: Color(0XFFC1C1C1),
                    unselectedFontSize: 1.2 * SizeConfig.textMultiplier,
                    selectedFontSize: 1.5 * SizeConfig.textMultiplier,
                    items: [
                      BottomNavigationBarItem(
                          icon: const Icon(
                            Icons.home,
                            // color: Color(0XFF1B6279),
                          ),
                          label: 'navbar.home'.tr()),
                      BottomNavigationBarItem(
                          icon: const Icon(
                            Icons.calendar_today_outlined,
                            // color: Color(0XFF1B6279),
                          ),
                          label: 'navbar.calendar'.tr()),
                      BottomNavigationBarItem(
                          icon: const Icon(
                            Icons.qr_code_scanner_outlined,
                            // color: Color(0XFF1B6279),
                          ),
                          label: 'navbar.attendance'.tr()),
                      BottomNavigationBarItem(
                          icon: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 12, left: 12, right: 12),
                                child: const Icon(Icons.message_sharp
                                    // color: Color(0XFF1B6279),
                                    ),
                              ),
                              messengerNotificationcount > 0
                                  ? Positioned(
                                      top: -5,
                                      right: 1,
                                      child: Container(
                                        width: 3.5 * SizeConfig.widthMultiplier,
                                        height:
                                            3.5 * SizeConfig.heightMultiplier,
                                        padding: EdgeInsets.all(2.0),
                                        decoration: new BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            messengerNotificationcount
                                                .toString(),
                                            style: TextStyle(
                                                fontSize:
                                                    SizeConfig.textMultiplier *
                                                        1.3,
                                                color: Colors.white,
                                                overflow: TextOverflow.ellipsis,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ))
                                  : SizedBox(),
                            ],
                          ),
                          label: 'navbar.messenger'.tr()),
                      BottomNavigationBarItem(
                          icon: new Icon(Icons.menu
                              // color: Color(0XFF1B6279),
                              ),
                          label: ''),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
