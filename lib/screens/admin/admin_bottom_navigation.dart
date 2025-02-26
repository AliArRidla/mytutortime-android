import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/custom_var.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/admin/admin_home.dart';
import 'package:mytutortime/screens/admin/messenger/admin_messenger.dart';
import 'package:mytutortime/screens/common-layouts/account_setting.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:mytutortime/size_config.dart';

class AdminBottomNavigation extends StatefulWidget {
  const AdminBottomNavigation({Key? key}) : super(key: key);

  @override
  State<AdminBottomNavigation> createState() => _AdminBottomNavigationState();
}

class _AdminBottomNavigationState extends State<AdminBottomNavigation> {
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

  // AuthenticationRepository _authenticationRepository = AuthenticationRepository();
  // _authenticationRepository.postTokenFcm(fcmToken);
    // TODO: implement initState
    super.initState();
    // TODO: implement initState
    super.initState();

    // // print('bottom navigationbar localnotificationsBloc hashcode is: ');
    // // print(identityHashCode(localnotificationsBloc));
    this._children = [
      // AdminHomeScreen(),

      BlocProvider.value(
        value: localnotificationsBloc,
        child: AdminMessengerList(),
      ),
      AccountSetting()
    ];
    _initializeLocalNotifications();

    _onMessageOpenedApp();
    _onMessageListenForeground();

    // print('logged in user is a parent and we can call FCM token now');
    _fcmToken();

    // please send to server
    // // print("------------------");
    // // print(fcmToken);
    // // print("------------------");
  }

  //when notification is clicked from the tray and the app is opened
  void _onMessageOpenedApp() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      // print(
          // 'notification is clicked from the tray, // printing from parent bottom navigation xx');
      // print('notification type:');
      // print(message.data['type']);

      if (message.data['type'] == "chatMessage") {
        // print('chat id is: ');
        // print(message.data['chatId']);
        localnotificationsBloc.add(
            LocalnotificationsEventRedirectToChatDetailScreen(
                message.data['chatId']));
        onTabTapped(3); //show messenger chat listing page
      }
      // if (notification != null && android != null) {
      //   showDialog(
      //       context: context,
      //       builder: (_) {
      //         return AlertDialog(
      //           title: Text(notification.title!),
      //           content: SingleChildScrollView(
      //               child: Column(
      //             children: [Text(notification.body!)],
      //           )),
      //         );
      //       });
      // }
    });
  }

  void _onMessageListenForeground() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      // print('new notification arrived');
      // print('message type is');
      // print(message.data['type']);

      if (message.data['type'] == "chatMessage") {
        // print('chat id is: ');
        // print(message.data['chatId']);
        localnotificationsBloc
            .add(LocalnotificationsEventUpdateMessengerCountForeground());
        // onTabTapped(3); //show messenger chat listing page
        if (message.data['chatId'] != this.userCurrentlyOnChatScreenWithId) {
          CustomSnackbarError.showErrorSnackbar(
              context, 'New message from ${message.data['fromUser']}');
        } else {
          // print(
              // 'user is already on the same chat detail screen, so local notification will not be shown xx2!');
        }
      }
      // If `onMessage` is triggered with a notification, construct our own
      // local notification to show to users using the created channel.
      // if (notification != null && android != null) {
      // if (notification != null && android != null) {
      //   flutterLocalNotificationsPlugin.show(
      //       notification.hashCode,
      //       notification.title,
      //       notification.body,
      //       NotificationDetails(
      //         android: AndroidNotificationDetails(
      //           channel.id,
      //           channel.name,
      //           channelDescription: channel.description,
      //           color: Colors.blue,
      //           playSound: true,
      //           icon: '@mipmap/ic_launcher',
      //           // other properties...
      //         ),
      //       ),
      //       payload: "hello this is the payloadddddd");
      // }
    });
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

  _fcmToken() async {
    //FCM token generation
    // fcmToken = await FirebaseMessaging.instance.getToken();

    // if (fcmToken != null) {
    //    _authenticationRepository.postTokenFcm(fcmToken);
    //   // print('obtained FCM token new in parent home page!');
    //   // print(fcmToken);
    //   //check if token exists in the database first
    //   bool exists = await _firebaseService.checkIfTokenExists(fcmToken!);

    //   //add token to the firestore database
    //   if (!exists) {
    //     var response = await _firebaseService.storeFCMToken(fcmToken!);
    //     // print(response);
    //   }
    // }

    // //if token is refreshed, store the token in the database
    // FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
    //   // print('// printing from ontokenRefresh method');
    //   // print('the newtoken is :');
    //   // print(newToken);

    //   bool exists = await _firebaseService.checkIfTokenExists(newToken);

    //   //add token to the firestore database
    //   if (!exists) {
    //     var response = await _firebaseService.storeFCMToken(newToken);
    //     // print(response);
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: localnotificationsBloc,
      child: BlocListener<LocalnotificationsBloc, LocalnotificationsState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is LocalnotificationsUpdated) {
            messengerNotificationcount = state.unreadMessages;
          }

          if (state is LocalnotificationsUpdateUsersCurrentChatScreenId) {
            // print(
                // 'BottomNavigation: LocalnotificationsUpdateUsersCurrentChatScreenId emittted');
            userCurrentlyOnChatScreenWithId = state.chatId;
          }
        },
        child: BlocBuilder<LocalnotificationsBloc, LocalnotificationsState>(
          builder: (context, state) {
            return Scaffold(
              // endDrawer: DrawerMenu(),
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
                      icon: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 10, left: 12, right: 12),
                            child: const Icon(Icons.message_sharp
                                // color: Color(0XFF1B6279),
                                ),
                          ),
                          messengerNotificationcount > 0
                              ? Positioned(
                                  top: -12,
                                  right: 0,
                                  child: Container(
                                    width: 6 * SizeConfig.widthMultiplier,
                                    height: 6 * SizeConfig.heightMultiplier,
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
                      icon: new Icon(Icons.settings
                          // color: Color(0XFF1B6279),
                          ),
                      label: 'Settings'),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
