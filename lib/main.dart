import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/calendarBlocs/calendarListing/parentcalendarlisting_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/messengerBlocs/MessageListing/parentmessagelist_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/blocs/teacherAttendance/teacherattendance_bloc.dart';
import 'package:mytutortime/blocs/teacherHome/teacherhome_bloc.dart';
import 'package:mytutortime/custom_var.dart';
import 'package:mytutortime/firebase_options.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/repositories/preferences_repository.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/admin/admin_bottom_navigation.dart';
import 'package:mytutortime/screens/authentication/login.dart';
import 'package:mytutortime/screens/common-layouts/account_setting.dart';
import 'package:mytutortime/screens/parent/bottom_navigation.dart';
import 'package:mytutortime/screens/parent/locale_bloc.dart';
import 'package:mytutortime/screens/teacher/teacherActivityFeed/create_feed_select_students.dart';
import 'package:mytutortime/screens/teacher/teacher_attendance_class.dart';
import 'package:mytutortime/screens/teacher/teacher_bottom_navigation.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:mytutortime/size_config.dart';
import 'package:url_launcher/url_launcher.dart';
import 'blocs/authentication/authentication_state.dart';
import 'blocs/authentication/authentication_event.dart';
import 'repositories/authentication_repository.dart';
import 'blocs/authentication/authentication_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart' as DotEnv;
import 'package:mytutortime/router.dart' as router;
// import 'package:splashscreen/splashscreen.dart';

const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications'
        'This channel is used for important notifications.', // description
    importance: Importance.max);

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('coba');
  print(message.data);
  // await Firebase.initializeApp();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  RemoteNotification? notification = message.notification;
  AndroidNotification? android = message.notification?.android;
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey();
Future main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  await DotEnv.dotenv.load(fileName: ".env");
  await EasyLocalization.ensureInitialized();
  await SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
  );

  // await Firebase.initializeApp();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Buat saluran notifikasi Android seperti sebelumnya
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  // Minta izin notifikasi untuk iOS
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>()
      ?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true, // Required to display a heads up notification
    badge: true,
    sound: true,
  ); 

  // final localeBloc = LocaleBloc(LocaleState(Locale('en', 'US')));
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print('User granted permission');
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    print('User granted provisional permission');
  } else {
    print('User declined or has not accepted permission');
  }

  await EasyLocalization.ensureInitialized();

  runApp(EasyLocalization(
    supportedLocales: [
      Locale('en', 'US'),
      Locale('zh', 'Hans'), //sc
      Locale('zh', 'Hant') //tc
    ],
    path: 'assets/lang',
    fallbackLocale: Locale('en', 'US'),
    child: App(
      authenticationRepository: AuthenticationRepository(),
      preferencesRepository: PreferencesRepository(),
      parentRepository: ParentRepository(),
      teacherRepository: TeacherRepository(),
      firebaseService: FirebaseService(),
    ),
  ));
}

class App extends StatelessWidget {
  final AuthenticationRepository authenticationRepository;
  final PreferencesRepository preferencesRepository;
  final ParentRepository parentRepository;
  final TeacherRepository teacherRepository;

  final FirebaseService firebaseService;

  const App(
      {Key? key,
      required this.authenticationRepository,
      required this.preferencesRepository,
      required this.parentRepository,
      required this.teacherRepository,
      required this.firebaseService})
      : assert(authenticationRepository != null, firebaseService != null),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    // parentRepository.getTokenStripe();
    // authenticationRepository.updateLanguange('en');
    // print("context from app " + context.locale.toString());
    // if (context.locale.countryCode == "Hant") {
    //   bahasaKode = "tc";
    // } else if (context.locale.countryCode == "Hans") {
    //   bahasaKode = "sc";
    // } else {
    //   bahasaKode = "en";
    // }

    return MultiRepositoryProvider(
        providers: [
          RepositoryProvider.value(
            value: authenticationRepository,
          ),
          RepositoryProvider.value(value: firebaseService),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) =>
                  PreferencesBloc(preferencesRepository: preferencesRepository),
            ),
            BlocProvider(
              create: (_) => AuthenticationBloc(
                  authenticationRepository: authenticationRepository),
            ),
            BlocProvider(
              create: (_) =>
                  ParentcalendarlistingBloc(parentRepository: parentRepository),
            ),
            BlocProvider(
                create: (_) =>
                    TeacherhomeBloc(teacherRepository: teacherRepository)),
            BlocProvider(
                create: (_) =>
                    TeacherattendanceBloc(teacherRepository: teacherRepository))
          ],
          child: AppView(),
        ));
  }
}

class AppView extends StatefulWidget {
  @override
  _AppViewState createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  final LocalnotificationsBloc localnotificationsBloc =
      LocalnotificationsBloc();
  String userCurrentlyOnChatScreenWithId = '';

  @override
  void initState() {
    super.initState();
    // Initialize local notification listeners
    // _onMessageOpenedApp();
    // _onMessageListenForeground();
  }


  @override
  Widget build(BuildContext context) {
    // SizeConfig().init(context);
    // LanguageSelectionWidget(languageDropdownValue: ,);
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitUp,
    // ]);
    // print("this");
    // print(context);

    return LayoutBuilder(builder: (context, constraints) {
      return OrientationBuilder(builder: (context, orientation) {
        SizeConfig().init(constraints, orientation);
        // print("this is " + context.locale.languageCode.toString());
        // setState(() {
        // EasyLocalization.of(context)!.setLocale(Locale(context.locale.languageCode, context.locale.countryCode));
        // });
        // LanguageSelectionWidget(languageDropdownValue: context.locale.languageCode, notifications: true,);
        return MaterialApp(
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            debugShowCheckedModeBanner: false,
            locale: context.locale,
            // onGenerateRoute: router.generateRoute,

            theme: ThemeData(
              // accentColor: Color(0XFFEC1C24),
              colorSchemeSeed: Color(0XFFEC1C24),
              appBarTheme: AppBarTheme(
                iconTheme: IconThemeData(color: Color(0xFFC1C1C1)),
                // 1
              ),
              // colorScheme: ColorScheme(primary: Color(0xFFC1C1C1))
              // primaryColorLight: Color(0XFFEC1C24),
              iconTheme: IconThemeData(color: Color(0xFFC1C1C1)),
              textTheme: TextTheme(
                displayLarge: TextStyle(
                  // titles
                  fontFamily: 'MuliBlack',
                  fontSize: 3.3 * SizeConfig.textMultiplier,
                  fontWeight: FontWeight.bold,
                  color: Color(0XFF303030),
                  // color: Colors.red,
                ),
                headlineLarge: TextStyle(
                  fontFamily: 'MuliExtraBold',
                  fontSize: 1.4 * SizeConfig.textMultiplier,
                  letterSpacing: 0.2 * SizeConfig.textMultiplier,
                ),
                bodySmall: TextStyle(
                  // for form placeholders
                  fontFamily: 'MuliRegular',
                  fontSize: 1.8 * SizeConfig.textMultiplier,
                  fontWeight: FontWeight.normal,
                  color: Color(0XFFC1C1C1),
                ),
                labelLarge: TextStyle(
                  fontFamily: 'MuliBold',
                  fontSize: 1.8 * SizeConfig.textMultiplier,
                  fontWeight: FontWeight.normal,
                  color: Color(0XFFFFFFFF),
                  // color: Colors.red,
                ),
                bodyLarge: TextStyle(
                  fontFamily: 'MuliRegular',
                  fontSize: 1.8 * SizeConfig.textMultiplier,
                  height: 1.8,
                  fontWeight: FontWeight.normal,
                  color: Color(0XFF303030),
                  // color: Colors.red,
                ),
                titleLarge: TextStyle(
                  fontFamily: 'MuliExtraBold',
                  fontSize: 1.4 * SizeConfig.textMultiplier,
                  height: 1.8,
                  fontWeight: FontWeight.normal,
                  color: Color(0XFF303030),
                ),
              ),
            ),
            routes: {
              'settings': (context) => AccountSetting(),
              'teacherAttendanceClassList': (context) =>
                  TeacherAttendanceClassList(),
              'createFeedSelectClassStudents': (context) =>
                  CreateFeedSelectStudents()
            },
            home: HomeBuilder());
      });
    });
  }
}

class HomeBuilder extends StatefulWidget {
  // const HomeBuilder({ Key? key }) : super(key: key);

  @override
  _HomeBuilderState createState() => _HomeBuilderState();
}

class _HomeBuilderState extends State<HomeBuilder> {
  // final LocalnotificationsBloc localnotificationsBloc =
  //     LocalnotificationsBloc();            

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthenticationBloc, AuthenticationState>(
      builder: (context, state) {
        if (state is AuthenticationInitial) {
          context.read<AuthenticationBloc>().add(AppLaunching());
          // return LoginPage();
        }

        if (state is AuthenticationNotAuthenticated) {
          // return Text('you are logged in!!!!');
          // return BottomNavigation();
          // print('state is not authenticated');
          return LoginPage();
        }

        if (state is AuthenticationAuthenticatedTeacher) {
          // print('state is authenticated teacher');
          return TeacherBottomNavigation();
        }

        if (state is AuthenticationAuthenticatedParent) {
          return BottomNavigation();
        }

        if (state is AuthenticationAuthenticatedAdmin) {
          return AdminBottomNavigation();
        }

        // return Container(
        //  return Text('testing');
        return LoginPage();

        // );
      },
    );
  }
}
