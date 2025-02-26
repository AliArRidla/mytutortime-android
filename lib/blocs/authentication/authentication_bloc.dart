import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:meta/meta.dart';
import 'package:mytutortime/models/user.dart';

import 'authentication_event.dart';
import 'authentication_state.dart';

// part 'authentication_event.dart';
// part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthenticationRepository _authenticationRepository;
  //example:
  // AuthenticationBloc({
  //   @required AuthenticationRepository authenticationRepository,
  //   @required UserRepository userRepository,
  // })  : assert(authenticationRepository != null),
  //       assert(userRepository != null),
  //       _authenticationRepository = authenticationRepository,
  //       _userRepository = userRepository,
  //       super(const AuthenticationState.unknown()) {
  //   _authenticationStatusSubscription = _authenticationRepository.status.listen(
  //     (status) => add(AuthenticationStatusChanged(status)),
  //   );
  // }

  //constructor
  AuthenticationBloc(
      {required AuthenticationRepository authenticationRepository})
      : assert(authenticationRepository != null),
        _authenticationRepository = authenticationRepository,
        super(AuthenticationInitial());

  @override
  Stream<AuthenticationState> mapEventToState(
    AuthenticationEvent event,
  ) async* {
    // TODO: implement mapEventToState

    //when authentication bloc is initialized, perform a shared_preference check
    if (event is AppLaunching) {
      // print('authentication App launching event is triggered');
      var result = await _authenticationRepository.checkIfUserLoggedIn();
      if (result != null) {
        // print('user exist in shared preference');
        // print(result);
        User userObject = User.fromJson(jsonDecode(result));
        // print('user object is ^^^^^^^^^^');
        // print(userObject);
        // print('the user role is ');
        // print(userObject.roleId);

        // roleId 3 is for teacher
        if (userObject.roleId == 3) {
          //
          yield AuthenticationAuthenticatedTeacher(user: userObject);
        } else if (userObject.roleId == 2) {
          //admin
          yield AuthenticationAuthenticatedAdmin(user: userObject);
        } else {
          yield AuthenticationAuthenticatedParent(user: userObject);
        }
      } else {
        // print('no saved user data is found');
        //yield AuthenticationNotAuthenticated
        yield AuthenticationNotAuthenticated();
      }
    }

    if (event is UserLoggedIn) {
      // yield AuthenticationAuthenticated(user: event.user);
      if (event.user!.roleId == 3) {
        //teacher
        yield AuthenticationAuthenticatedTeacher(user: event.user);
      } else if (event.user!.roleId == 2) {
        //admin
        yield AuthenticationAuthenticatedAdmin(user: event.user);
      } else {
        //parent
        yield AuthenticationAuthenticatedParent(user: event.user);
      }
    }

    if (event is UserLoggedOut) {
      try {                
        var res = await _authenticationRepository.logOut();
        if (res == "failed") {
          print('something went wrong while trying to logout');
        } else {
          print('trying to logout successfully');
          yield AuthenticationNotAuthenticated();
        }
      } catch (e) {
        // print('something went wrong while trying to logout' + e.toString());
      }
    }
  }
}
