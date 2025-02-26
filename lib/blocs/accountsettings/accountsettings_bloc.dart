import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:mytutortime/blocs/authentication/authentication_bloc.dart';
import 'package:mytutortime/blocs/authentication/authentication_event.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/models/user.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:meta/meta.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'accountsettings_event.dart';
part 'accountsettings_state.dart';

class AccountsettingsBloc
    extends Bloc<AccountsettingsEvent, AccountsettingsState> {
  final AuthenticationRepository _authenticationRepository;
  final AuthenticationBloc _authenticationBloc;
  final FirebaseService _firebaseService;
  LocalnotificationsBloc localnotificationsBloc = LocalnotificationsBloc();

  // AccountsettingsBloc() : super(AccountsettingsInitial());
  // AccountsettingsBloc({this._authenticationRepository}): assert(_authenticationRepository != null);

  AccountsettingsBloc({
    required AuthenticationRepository authenticationRepository,
    required AuthenticationBloc authenticationBloc,
    required FirebaseService firebaseService,
  })  : assert(authenticationRepository != null),
        assert(authenticationBloc != null),
        assert(firebaseService != null),
        _authenticationRepository = authenticationRepository,
        _authenticationBloc = authenticationBloc,
        _firebaseService = firebaseService,
        super(AccountsettingsInitial());

  // @override
  // AccountsettingsState get initialState => AccountsettingsInitial();

  @override
  Stream<AccountsettingsState> mapEventToState(
    AccountsettingsEvent event,
  ) async* {
    if (event is InitialAccount) {
      yield AccountsettingsLoading();
      await Future.delayed(Duration(seconds: 1));
      var data = await _authenticationRepository.checkIfUserLoggedIn();

      if (data != null) {
        var decodedUser = jsonDecode(data);
        User userObject = new User(
            id: decodedUser['id'],
            roleId: decodedUser['roleId'],
            accessToken: decodedUser['accessToken'],
            fcmToken: decodedUser['fcmToken'],
            email: decodedUser['email'],
            firstName: decodedUser['firstName'],
            lastName: decodedUser['lastName'],
            contactNo: decodedUser['contactNo'],
            address: decodedUser['address'],
            accNos: decodedUser['accNos'],
            schoolIds: decodedUser['schoolIds'],
            children: decodedUser['children']);
        // print('the user role is ');
        // print(userObject.roleId);

        String kidsString = '';

        if (userObject.roleId != 3) {
          //not teacher

          List<dynamic> kids = [];

          if (decodedUser['children'] != null) {
            // print('parent has at least one kid!!!!');

            // List<Child> listofkids = decodedUser['children'].map((item) =>  Child.fromJson(item)).toList();
            decodedUser['children'].forEach((item) {
              // print('printing each kids name now');
              // print(item);
              var decodedKid = item;
              // print(decodedKid['firstName']);
              if (kids.isNotEmpty) {
                kids.add('\n');
              }
              kids.add(decodedKid['firstName']);
            });

            // String kidsString = kids.join(",");
            kidsString = kids.join();

            // print('final kids name list');
            // print(kidsString);
            // print('created list of kids');
            // print(listofkids);
            // listofkids.forEach((element) {
            //     print('printing each kids in the list now ><><><><');
            //     print( element.toJson());
            // });
          }
          // yield AccountsettingsParent(user: userObject, childrenNames: kidsString);
          yield AccountsettingsLoaded(
              user: userObject, childrenNames: kidsString);
        } else {
          yield AccountsettingsLoaded(
              user: userObject, childrenNames: kidsString);
        }
        // print('user data is not empty');
      } else {
        // print('accountsettingBloc: data is null!');
      }
    }

    if (event is AccountInfoChanged) {
      //to enable the update button atleast one of the value must have changed and valid
      List errorMsg = [];
      if (event.roleId == 3) {
        //teacher
        //check if any value has been modified
        if (event.newPhone != event.oldPhone) {
          //teacher can only update phone number
          // print('value of phone number is');
          // print(event.newPhone);

          if (event.newPhone != null) {
            // print('phone number is not null');
            if (event.newPhone!.length < 8 && event.newPhone!.length != 0) {
              errorMsg
                  .add('account_reset_password_page.phone_number_length'.tr());
            }
          }
        }
      } else {
        //parent

        if (event.newEmail != event.oldEmail ||
            event.newAddress != event.oldAddress ||
            event.newPhone != event.oldPhone) {
          //something must have changed
          // String errorMsg = '';

          //email check
          if (event.newEmail != event.oldEmail) {
            if (!RegExp(
                    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                .hasMatch(event.newEmail!)) {
              errorMsg.add('account_reset_password_page.invalid_email'.tr());
            }
          }

          // phone number check
          if (event.newPhone != event.oldPhone) {
            if (event.newPhone != null) {
              if (event.newPhone!.length <= 7) {
                errorMsg.add(
                    'account_reset_password_page.phone_number_length'.tr());
              }
            }
          }

          //address check
          if (event.newAddress != event.oldAddress) {
            if (event.newAddress != null) {
              if (event.newAddress!.length < 1) {
                errorMsg.add('account_reset_password_page.empty_Address'.tr());
              }
            }
          }
        }
      }

      if (errorMsg.length > 0) {
        // print('error list is greater than 0');
        yield DisableUpdateButton(errorMsg.first);
      } else {
        yield EnableUpdateButton();
      }
    }

    if (event is LogOutButton) {
      try {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? oldToken = prefs
            .getString('fcmToken'); // Ambil token lama dari SharedPreferences
        if (prefs.containsKey('user')) {
          var userDataString = prefs.getString('user')!;
          var userData = json.decode(userDataString);
          int idUser = userData['id'];
          print("🚀 ~ idUser:" + idUser.toString());
          print("🚀 ~ oldToken:" + oldToken.toString());
          await _authenticationRepository.deleteTokenFcm(idUser, oldToken);
          await _firebaseService.firebaseLogout();
          await FirebaseMessaging.instance.deleteToken();
          await localnotificationsBloc.close();
          await prefs.remove('fcmToken');
          _authenticationBloc.add(UserLoggedOut());
        } else {
          print("gagal");
        }
      } catch (e) {
        print("notif failed logout account firebase");
      }
    }

    if (event is UpdateAccount) {
      // accountSettingsBloc.add(UpdateAccount(_useremail,_userAddress,_userPhone));

      yield AccountInfoUpdateLoading();
      var data = await _authenticationRepository.updateProfile(
          email: event.newEmail,
          phoneNumber: event.newPhone,
          address: event.newAddress);

      if (data['status'] == "failed") {
        // print('account setting bloc: update failed');
        yield AccountInfoUpdateError(data['message']);
      }

      if (data['status'] == "success") {
        // print('account setting bloc: update successful');
        yield AccountInfoUpdatedSuccess();
      }
    }
  }
}
