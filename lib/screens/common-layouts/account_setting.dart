import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:mytutortime/blocs/accountsettings/accountsettings_bloc.dart';
import 'package:mytutortime/blocs/authentication/authentication_bloc.dart';
import 'package:mytutortime/blocs/authentication/authentication_state.dart';
import 'package:mytutortime/blocs/languagecubit/language_switch_cubit.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/blocs/teacherAttendance/teacherattendance_bloc.dart';
import 'package:mytutortime/blocs/teacherHome/teacherhome_bloc.dart';
import 'package:mytutortime/custom_var.dart';
import 'package:mytutortime/main.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:mytutortime/repositories/language_repository.dart';
import 'package:mytutortime/repositories/preferences_repository.dart';
import 'package:mytutortime/screens/authentication/reset_pasword.dart';
import 'package:mytutortime/screens/common-layouts/update_account_successful.dart';
import 'package:mytutortime/screens/common-layouts/update_password_successful.dart';
import 'package:mytutortime/screens/parent/locale_bloc.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/custom_button_styles.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountSetting extends StatefulWidget {
  @override
  _AccountSettingState createState() => _AccountSettingState();
}

class _AccountSettingState extends State<AccountSetting> {
  bool _notifications = true;
  var _languageDropdownValue = "US";

  String _userName = '';
  String? _userPhone = '';
  String _useremail = '';

  String? _userAddress = '';
  String _childrenNames = '';
  int _userRole = 0;

  String? _oldUserPhone = '';
  String? _oldUserAddress = '';
  String _oldUserEmail = '';

  bool _enableUpdateButton = false;
  String _error = '';

  LanguageRepository _languageRepository = LanguageRepository();
  PreferencesRepository _preferencesRepository = PreferencesRepository();
  FirebaseService _firebaseService = FirebaseService();
  AuthenticationRepository _authenticationRepository =
      AuthenticationRepository();

  void onChanged(accountSettingsBloc) {
    // // print('on changed function is called');
    accountSettingsBloc.add(AccountInfoChanged(_oldUserEmail, _oldUserAddress,
        _oldUserPhone, _useremail, _userAddress, _userPhone, _userRole));
  }

  void updateAccount(accountSettingsBloc) {
    // // print('calling update account function');
    accountSettingsBloc
        .add(UpdateAccount(_useremail, _userAddress, _userPhone));
  }

  void enableNotifications() async {
    // Create an Android notification channel
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'enabled_channel', // id
      'Enabled Notifications', // name
      importance: Importance.high,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    // Show a notification to indicate that notifications are enabled
    const NotificationDetails notificationDetails =
        NotificationDetails(android: null, iOS: null);

    await flutterLocalNotificationsPlugin.show(
      0, // id
      'Notifications Enabled', // title
      'You have enabled notifications', // body
      notificationDetails,
    );

    // Request a new FCM token
    var _fcmToken = await FirebaseMessaging.instance.getToken();

    if (_fcmToken != null) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? oldToken = prefs
          .getString('fcmToken'); // Ambil token lama dari SharedPreferences
      print("🚀 ~ _AccountSettingState ~ voidenableNotifications ~ oldToken:" +
          oldToken.toString());
      if (prefs.containsKey('user')) {
        var userDataString = prefs.getString('user')!;
        var userData = json.decode(userDataString);
        int idUser = userData['id'];

        bool exist = await _firebaseService.checkIfTokenExists(_fcmToken);
        print("🚀 ~ _AccountSettingState ~ voidenableNotifications ~ exist:" + exist.toString());
        if (!exist) {
          // Jika token belum ada, simpan token FCM ke database
          await _firebaseService.storeFCMToken(_fcmToken);

          // Jika ada oldToken, hapus token lama dan update token baru di backend
          if (oldToken != null) {
            await _authenticationRepository.deleteTokenFcm(
              idUser,
              oldToken,
            );
            // Update token di backend
            await _authenticationRepository.updateTokenFcm(oldToken, _fcmToken);
          } else {
            // Jika tidak ada oldToken, langsung simpan token baru ke server
            await _authenticationRepository.addTokenFcm(_fcmToken);
          }

          // Simpan token FCM baru ke SharedPreferences
          await prefs.setString('fcm_token', _fcmToken);
        }
      }

      // Periksa apakah token sudah ada di database
    }

    // Enable foreground notification presentation options
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Enable auto initialization of Firebase Messaging
    FirebaseMessaging.instance.setAutoInitEnabled(true);
  }

  void disableNotifications() async {

    SharedPreferences prefs = await SharedPreferences.getInstance();
      String? oldToken = prefs
          .getString('fcm_token'); // Ambil token lama dari SharedPreferences
      print("🚀 ~ _AccountSettingState ~ voidenableNotifications ~ oldToken:" +
          oldToken.toString());
      if (prefs.containsKey('user')) {
        var userDataString = prefs.getString('user')!;
        var userData = json.decode(userDataString);
        int idUser = userData['id'];

const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'disabled_channel', // id
      'Disabled Notifications', // name
      importance: Importance.none,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    const NotificationDetails notificationDetails =
        NotificationDetails(android: null, iOS: null);

    await flutterLocalNotificationsPlugin.show(
      0, // id
      'Notifications Disabled', // title
      'You have disabled notifications', // body
      notificationDetails,
    );

    FirebaseMessaging.instance.deleteToken();
    _authenticationRepository.deleteTokenFcm(idUser, oldToken);
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: false, // Required to display a heads up notification
      badge: false,
      sound: false,
    );

    FirebaseMessaging.instance.setAutoInitEnabled(false);

        }

    
  }

  @override
  Widget build(BuildContext context) {  

    return Scaffold (
        // key: widget.scaffoldKey,
        // endDrawer: DrawerMenu(),
        backgroundColor: Color(0XFFFFFFFF),
        appBar: AppBar(
          iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
          backgroundColor: Color(0XFFFFFFFF),
          elevation: 1,
          shadowColor: Color(0xFFE8E8E8),
          centerTitle: true,
          title: Text(
              // 'parent_home_page.title'.tr(),
              'drawer_menu_items.settings'.tr(),
              style: CustomTextStyle.drawerMenuText(context)),
        ),
        // body: SingleChildScrollView(
        body: MultiBlocProvider(
          providers: [
            BlocProvider(
                lazy: false,
                create: (context) => AccountsettingsBloc(
                    authenticationRepository:
                        context.read<AuthenticationRepository>(),
                    authenticationBloc:
                        BlocProvider.of<AuthenticationBloc>(context),
                    firebaseService: _firebaseService)
                  ..add(InitialAccount())),
            BlocProvider(
                create: (context) => PreferencesBloc(
                    preferencesRepository: _preferencesRepository)
                  ..add(InitialEventPref()))
          ],
          child: BlocListener<AccountsettingsBloc, AccountsettingsState>(
              listener: (context, state) {
            if (state is AccountsettingsLoading) {
              _error = '';
              _enableUpdateButton = false;
            }

            if (state is AccountsettingsLoaded) {
              _oldUserPhone = state.user.contactNo;
              _oldUserEmail = state.user.email!;
              _oldUserAddress = state.user.address;

              _userPhone = state.user.contactNo;
              _userAddress = state.user.address;
              _useremail = state.user.email!;
              _userName = state.user.firstName! + ' ' + state.user.lastName!;
              _userRole = state.user.roleId!;
              _childrenNames = state.childrenNames;
            }

            // if(state is AccountInfoEdited){
            //   _useremail = state.newEmail;
            //   _userPhone = state.newPhone;
            //   _userAddress = state.newAddress;
            // }

            if (state is DisableUpdateButton) {
              this._enableUpdateButton = false;
              this._error = state.error;
            }

            if (state is EnableUpdateButton) {
              this._error = '';
              this._enableUpdateButton = true;
            }

            if (state is AccountInfoUpdateError) {
              CustomSnackbarError.showErrorSnackbar(context, state.error);
            }
            if (state is AccountInfoUpdatedSuccess) {
              BlocProvider.of<AccountsettingsBloc>(context)
                ..add(InitialAccount());
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => UpdateAccountSuccessful()),
              );
            }
          }, child: BlocBuilder<AccountsettingsBloc, AccountsettingsState>(
            builder: (context, state) {
              if (state is AccountsettingsLoading) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.only(
                        // top: 30 * SizeConfig.heightMultiplier,
                        // bottom: 10 * SizeConfig.heightMultiplier
                        ),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (state is AccountInfoUpdateLoading) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.only(
                        // top: 30 * SizeConfig.heightMultiplier,
                        // bottom: 10 * SizeConfig.heightMultiplier
                        ),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              // if (state is AccountsettingsLoaded) {

              return ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.all(8.0),
                  children: <Widget>[
                    Container(
                      decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(
                                  width: 1.0, color: Color(0xFFE8E8E8)))),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Flexible(
                              child: Container(
                                  width: 17.0 * SizeConfig.widthMultiplier,
                                  padding: EdgeInsets.only(
                                      left: 2.0 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    'account_settings_page.form_name'.tr(),
                                    textAlign: TextAlign.left,
                                    style: CustomTextStyle.formLabel(context),
                                  ))),
                          Flexible(
                            // flex: 3,
                            flex: 2,
                            child: TextFormField(
                              enabled: false,
                              initialValue: _userName,
                              style: CustomTextStyle.formValueDisabled(context),
                              decoration:
                                  InputDecoration(border: InputBorder.none),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(
                                  width: 1.0, color: Color(0xFFE8E8E8)))),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Flexible(
                              // child: Text('account_settings_page.form_phone'.tr(), textAlign: TextAlign.left,style:CustomTextStyle.formLabel(context),)
                              // ),
                              child: Container(
                                  width: 15.0 * SizeConfig.widthMultiplier,
                                  padding: EdgeInsets.only(
                                      left: 2.0 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    'account_settings_page.form_phone'.tr(),
                                    textAlign: TextAlign.left,
                                    style: CustomTextStyle.formLabel(context),
                                  ))),
                          Flexible(
                            // flex: 3,
                            flex: 2,
                            child: TextFormField(
                              enabled: true,

                              // initialValue: state.user.contactNo != null ? state.user.contactNo : '',

                              initialValue: _userPhone,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'[0-9]')),
                              ],
                              style: CustomTextStyle.formValue(context),
                              decoration:
                                  InputDecoration(border: InputBorder.none),
                              onChanged: (value) {
                                // // print('on change is triggered for phone number');
                                _userPhone = value;
                                onChanged(BlocProvider.of<AccountsettingsBloc>(
                                    context));
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(
                                  width: 1.0, color: Color(0xFFE8E8E8)))),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Flexible(
                              // child: Text('account_settings_page.form_email'.tr(), textAlign: TextAlign.left,style:CustomTextStyle.formLabel(context),)
                              child: Container(
                                  width: 20.0 * SizeConfig.widthMultiplier,
                                  padding: EdgeInsets.only(
                                      left: 2.0 * SizeConfig.widthMultiplier),
                                  child: Text(
                                    'account_settings_page.form_email'.tr(),
                                    textAlign: TextAlign.left,
                                    style: CustomTextStyle.formLabel(context),
                                  ))),
                          Flexible(
                            flex: 2,
                            child: TextFormField(
                              textAlign: TextAlign.left,
                              enabled: _userRole == 4 ? true : false,
                              // initialValue: state.user.email,
                              initialValue: _useremail,
                              maxLines: null,
                              // maxLines: null,
                              style: _userRole == 4
                                  ? CustomTextStyle.formValue(context)
                                  : CustomTextStyle.formValueDisabled(context),
                              onChanged: (value) {
                                _useremail = value;
                                onChanged(BlocProvider.of<AccountsettingsBloc>(
                                    context));
                              },
                              // style: CustomTextStyle.formValueDisabled(context),
                              decoration: InputDecoration(
                                // isDense: true,
                                border: InputBorder.none,
                                // hintText: 'manasmohamedthisislongtext@wecreate.com.hk',
                                // hintMaxLines: 1,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_userRole == 4)
                      Container(
                        decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    width: 1.0, color: Color(0xFFE8E8E8)))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                                // child: Text('account_settings_page.form_email'.tr(), textAlign: TextAlign.left,style:CustomTextStyle.formLabel(context),)
                                child: Container(
                                    width: 20.0 * SizeConfig.widthMultiplier,
                                    padding: EdgeInsets.only(
                                        left: 2.0 * SizeConfig.widthMultiplier),
                                    child: Text(
                                      'account_settings_page.form_address'.tr(),
                                      textAlign: TextAlign.left,
                                      style: CustomTextStyle.formLabel(context),
                                    ))),
                            Flexible(
                              flex: 2,
                              child: TextFormField(
                                textAlign: TextAlign.left,
                                enabled: true,
                                initialValue: _userAddress,
                                onChanged: (value) {
                                  _userAddress = value;
                                  onChanged(
                                      BlocProvider.of<AccountsettingsBloc>(
                                          context));
                                },
                                maxLines: null,
                                // maxLines: null,
                                style: CustomTextStyle.formValue(context),
                                decoration: InputDecoration(
                                  // isDense: true,
                                  border: InputBorder.none,
                                  // hintText: 'manasmohamedthisislongtext@wecreate.com.hk',
                                  // hintMaxLines: 1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (_userRole == 4)
                      Container(
                        decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    width: 1.0, color: Color(0xFFE8E8E8)))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                                // child: Text('account_settings_page.form_email'.tr(), textAlign: TextAlign.left,style:CustomTextStyle.formLabel(context),)
                                child: Container(
                                    width: 20.0 * SizeConfig.widthMultiplier,
                                    padding: EdgeInsets.only(
                                        left: 2.0 * SizeConfig.widthMultiplier),
                                    child: Text(
                                      'account_settings_page.form_child'.tr(),
                                      textAlign: TextAlign.left,
                                      style: CustomTextStyle.formLabel(context),
                                    ))),
                            Flexible(
                              flex: 2,
                              child: TextFormField(
                                textAlign: TextAlign.left,
                                enabled: false,

                                initialValue: _childrenNames.isEmpty
                                    ? 'none'
                                    : _childrenNames,
                                maxLines: null,
                                // maxLines: null,
                                style:
                                    CustomTextStyle.formValueDisabled(context),
                                decoration: InputDecoration(
                                  // isDense: true,
                                  border: InputBorder.none,
                                  // hintText: 'manasmohamedthisislongtext@wecreate.com.hk',
                                  // hintMaxLines: 1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    _userRole == 4 || _userRole == 3
                        ? BlocBuilder<PreferencesBloc, PreferencesState>(
                            builder: (context, state) {
                              if (state is PreferencesLoaded) {
                                // _languageDropdownValue = bahasaKode!;
                                _languageDropdownValue =
                                    context.locale.countryCode!;
                              }
                              if (state is PreferencesUpdated) {
                                // _languageDropdownValue = bahasaKode!;
                                _languageDropdownValue =
                                    context.locale.countryCode!;
                              }

                              return Container(
                                decoration: BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(
                                            width: 1.0,
                                            color: Color(0xFFE8E8E8)))),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Flexible(
                                        child: Container(
                                            width: 18.0 *
                                                SizeConfig.widthMultiplier,
                                            padding: EdgeInsets.only(
                                                left: 2.0 *
                                                    SizeConfig.widthMultiplier),
                                            child: Text(
                                              'account_settings_page.form_language'
                                                  .tr(),
                                              textAlign: TextAlign.left,
                                              style: CustomTextStyle.formLabel(
                                                  context),
                                            ))),
                                    Flexible(
                                      flex: 2,
                                      child: DropdownButtonFormField(
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                        ),
                                        // value: _languageDropdownValue,
                                        value: _languageDropdownValue,
                                        onChanged: (dynamic value) => {
                                          // // print("aaaaa " + value),
                                          // _languageDropdownValue = bahasaKode!,
                                          if (value == 'Hant')
                                            {
                                              BlocProvider.of<TeacherhomeBloc>(
                                                  context)
                                                ..add(RefreshClassListGo()),
                                              BlocProvider.of<PreferencesBloc>(
                                                      context)
                                                  .add(UpdatePreferences(
                                                      lang: 'tc',
                                                      isOn: _notifications)),
                                              context.setLocale(
                                                  Locale('zh', 'Hant')),
                                              EasyLocalization.of(context)!
                                                  .setLocale(
                                                      Locale('zh', 'Hant'))
                                            },
                                          if (value == 'Hans')
                                            {
                                              BlocProvider.of<TeacherhomeBloc>(
                                                  context)
                                                ..add(RefreshClassListGo()),
                                              BlocProvider.of<PreferencesBloc>(
                                                      context)
                                                  .add(UpdatePreferences(
                                                      lang: 'sc',
                                                      isOn: _notifications)),
                                              context.setLocale(
                                                  Locale('zh', 'Hans')),
                                              EasyLocalization.of(context)!
                                                  .setLocale(
                                                      Locale('zh', 'Hans'))
                                            },
                                          if (value == 'US')
                                            {
                                              BlocProvider.of<TeacherhomeBloc>(
                                                  context)
                                                ..add(RefreshClassListGo()),
                                              BlocProvider.of<PreferencesBloc>(
                                                      context)
                                                  .add(UpdatePreferences(
                                                      lang: 'en',
                                                      isOn: _notifications)),
                                              context.setLocale(
                                                  Locale('en', 'US')),
                                              // EasyLocalization.of(context)!
                                              //     .setLocale(Locale('zh', 'HK'))
                                            }
                                        },
                                        items: [
                                          DropdownMenuItem(
                                            child: Text(
                                              'English',
                                              style: CustomTextStyle.formValue(
                                                  context),
                                              textAlign: TextAlign.center,
                                            ),
                                            value: 'US',
                                            onTap: () => {
                                              // bahasaKode = 'en',
                                              BlocProvider.of<TeacherhomeBloc>(
                                                  context)
                                                ..add(RefreshClassListGo()),
                                              BlocProvider.of<
                                                      TeacherattendanceBloc>(
                                                  context)
                                                ..add(RefreshClassList()),
                                              // _authenticationRepository.updateLanguange('en'),
                                            },
                                          ),
                                          DropdownMenuItem(
                                            child: Text('繁體中文',
                                                style:
                                                    CustomTextStyle.formValue(
                                                        context)),
                                            value: 'Hant',
                                            onTap: () => {
                                              // bahasaKode = 'tc',
                                              BlocProvider.of<TeacherhomeBloc>(
                                                  context)
                                                ..add(RefreshClassListGo()),
                                              BlocProvider.of<
                                                      TeacherattendanceBloc>(
                                                  context)
                                                ..add(RefreshClassList()),
                                              // _authenticationRepository.updateLanguange('tc'),
                                            },
                                          ),
                                          DropdownMenuItem(
                                            child: Text('简体中文',
                                                style:
                                                    CustomTextStyle.formValue(
                                                        context)),
                                            value: 'Hans',
                                            onTap: () => {
                                              // bahasaKode = 'sc',
                                              BlocProvider.of<TeacherhomeBloc>(
                                                  context)
                                                ..add(RefreshClassListGo()),
                                              BlocProvider.of<
                                                      TeacherattendanceBloc>(
                                                  context)
                                                ..add(RefreshClassList()),
                                              // _authenticationRepository.updateLanguange('sc'),
                                            },
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              );
                            },
                          )
                        : SizedBox(),
                    BlocBuilder<PreferencesBloc, PreferencesState>(
                      builder: (context, state) {
                        // // print(state);
                        // // print("// print from settings : " +
                        //     context.locale.toString());

                        if (state is PreferencesLoaded) {
                          // _languageDropdownValue = state.lang;
                          _notifications = state.notification;
                          BlocProvider.of<TeacherhomeBloc>(context)
                              .add(RefreshClassListGo());
                        }
                        if (state is PreferencesUpdated) {
                          // _languageDropdownValue = state.lang;
                          _notifications = state.notification;
                          'parent_calendar_page.title'.tr();
                        }
                        return Container(
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                      width: 1.0, color: Color(0xFFE8E8E8)))),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Flexible(
                                  flex: 2,
                                  // child: Text('account_settings_page.form_email'.tr(), textAlign: TextAlign.left,style:CustomTextStyle.formLabel(context),)
                                  child: Container(
                                      width: 20.0 * SizeConfig.widthMultiplier,
                                      padding: EdgeInsets.only(
                                          left:
                                              2.0 * SizeConfig.widthMultiplier),
                                      child: Text(
                                        'account_settings_page.form_notification'
                                            .tr(),
                                        textAlign: TextAlign.left,
                                        style:
                                            CustomTextStyle.formLabel(context),
                                      ))),
                              Flexible(
                                flex: 1,
                                child: Text(
                                  _notifications
                                      ? 'account_settings_page.notification_on'
                                          .tr()
                                      : 'account_settings_page.notification_off'
                                          .tr(),
                                  style: CustomTextStyle.formValue(context),
                                  textAlign: TextAlign.left,
                                ),
                                // TextFormField(
                                //   textAlign: TextAlign.left,
                                //   enabled: true,
                                //   initialValue: _notifications ? "off" : "on",
                                //   maxLines: null,

                                //   // maxLines: null,
                                //   style: CustomTextStyle.formValue(context),
                                //   decoration: InputDecoration(
                                //     // isDense: true,
                                //     border: InputBorder.none,
                                //     // hintText: 'manasmohamedthisislongtext@wecreate.com.hk',
                                //     // hintMaxLines: 1,
                                //   ),
                                // ),
                              ),
                              Flexible(
                                flex: 1,
                                child: Transform.scale(
                                  scale: 0.7,
                                  alignment: Alignment.centerRight,
                                  child: CupertinoSwitch(
                                      value: _notifications,
                                      activeColor: Color(0xFF0071BB),
                                      trackColor: Colors.grey,
                                      onChanged: (value) async {
                                        setState(() {
                                          value
                                              ? enableNotifications()
                                              : disableNotifications();
                                        });
                                        BlocProvider.of<PreferencesBloc>(
                                                context)
                                            .add(UpdatePreferences(
                                                lang: _languageDropdownValue,
                                                isOn: value));
                                      }),
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    ),
                    // ],
                    SizedBox(
                      height: 2.0 * SizeConfig.heightMultiplier,
                    ),
                    Text(
                      _error,
                      textAlign: TextAlign.center,
                      style: CustomTextStyle.formErrorText(context),
                    ),
                    SizedBox(
                      height: 5.0 * SizeConfig.heightMultiplier,
                    ),
                    Container(
                      child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _enableUpdateButton
                                  ? SizedBox(
                                      width: 70.0 * SizeConfig.widthMultiplier,
                                      height: 5.0 * SizeConfig.heightMultiplier,
                                      child: OutlinedButton(
                                          style: CustomButtonStyle
                                              .buttonOutlineStyle(context),
                                          onPressed: () => {
                                                // // print(
                                                //     'update button is pressed'),
                                                updateAccount(BlocProvider.of<
                                                        AccountsettingsBloc>(
                                                    context))
                                                // Navigator.push(
                                                //   context,
                                                //   MaterialPageRoute(
                                                //       // builder: (context) => SignupPage()),
                                                //       builder: (context) => ResetPasswordPage()),
                                                //       // builder: (context) => ResetPasswordSuccessful()),
                                                // ),
                                              },
                                          child: Text(
                                            'account_settings_page.button_update_account'
                                                .tr(),
                                            textAlign: TextAlign.center,
                                            style: CustomTextStyle
                                                .outlineButtonText(context),
                                          )),
                                    )
                                  : SizedBox(
                                      height:
                                          0.0 * SizeConfig.heightMultiplier),
                              SizedBox(
                                  height: 3.0 * SizeConfig.heightMultiplier),
                              SizedBox(
                                width: 70.0 * SizeConfig.widthMultiplier,
                                height: 5.0 * SizeConfig.heightMultiplier,
                                child: OutlinedButton(
                                    style: CustomButtonStyle.buttonOutlineStyle(
                                        context),
                                    onPressed: () => {
                                          // // print(
                                          //     'reset password button is pressed'),
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                // builder: (context) => SignupPage()),
                                                builder: (context) =>
                                                    ResetPasswordPage()),
                                            // builder: (context) => UpdatePasswordSuccessful()),
                                          ),
                                        },
                                    child: Text(
                                      'account_settings_page.button_resetPassword'
                                          .tr(),
                                      textAlign: TextAlign.center,
                                      style: CustomTextStyle.outlineButtonText(
                                          context),
                                    )),
                              ),
                              SizedBox(
                                  height: 3.0 * SizeConfig.heightMultiplier),
                              SizedBox(
                                width: 70.0 * SizeConfig.widthMultiplier,
                                height: 5.0 * SizeConfig.heightMultiplier,
                                child: OutlinedButton(
                                    style: CustomButtonStyle.buttonOutlineStyle(
                                        context),
                                    onPressed: () => {
                                          // authenticationBloc.add(UserLoggedOut())
                                          flutterLocalNotificationsPlugin
                                              .cancelAll(),

                                          // // print('Signout button is pressed'),                                          
                                          BlocProvider.of<AccountsettingsBloc>(
                                                  context)
                                              .add(LogOutButton()),
                                          if (_userRole != 2)
                                            {Navigator.of(context).pop()}

                                          // // print('Signout button is pressed')
                                        },
                                    child: Text(
                                      'account_settings_page.button_signout'
                                          .tr(),
                                      textAlign: TextAlign.center,
                                      style: CustomTextStyle.outlineButtonText(
                                          context),
                                    )),
                              ),
                              // Container(
                              //   child: Icon(TutorTimeIcons.icons_child),
                              // )
                            ],
                          )),
                    )
                  ]);
              // }
              // return Text('error');
            },
          )),
        )
        // ),
        );
  }
}
