import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:meta/meta.dart';
import 'package:mytutortime/blocs/authentication/authentication_bloc.dart';
import 'package:mytutortime/blocs/authentication/authentication_event.dart';
import 'package:mytutortime/services/firebase_service.dart';

import 'login_event.dart';
import 'login_state.dart';

// part 'login_event.dart';
// part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthenticationRepository _authenticationRepository;
  final AuthenticationBloc _authenticationBloc;
  final FirebaseService _firebaseService;

  LoginBloc(
      {required AuthenticationRepository authenticationRepository,
      required AuthenticationBloc authenticationBloc,
      required FirebaseService firebaseService})
      : _authenticationRepository = authenticationRepository,
        _authenticationBloc = authenticationBloc,
        _firebaseService = firebaseService,
        super(LoginInitial());

  // LoginState get initialState => LoginInitial();

  @override
  Stream<LoginState> mapEventToState(
    LoginEvent event,
  ) async* {
    if (event is LoginWithEmailAndPassword) {
      yield* _loginWithEmailAndPasswordToState(event);
    }
  }

  Stream<LoginState> _loginWithEmailAndPasswordToState(
      LoginEvent event) async* {
    if (event is LoginWithEmailAndPassword) {
      // yield _mapLoginWithEmailAndPasswordToState(event,state);
      // yield _mapLoginSubmittedToState(events,state);
      // print('reached login bloc LoginWithEmailAndPassword function');
      yield LoginLoading();

      // await Future.delayed(const Duration(seconds: 2));

      try {
        // print('inside the try bloc');

        // var message = await this._authenticationRepository.logIn(email: event.email, password: event.password);
        var message = await this
            ._authenticationRepository
            .logIn(email: event.email, password: event.password);

        //  print('the login status is: ----'+result);

        if (message['status'] == "failed") {
          // print('login failed');
          yield LoginError(error: message['message']);
        }
        if (message['status'] == "success") {
          // print("login to success tapi tidak login" + jsonEncode(message['user']));
          // print('login success');

          // print("firebase " + event.email);
          // print("firebase password " + event.password);
          //login firebase as well
          var firebaseLoginMessage = await _firebaseService
              .firebaseSignInwithEmailAndPassword(event.email, event.password);
          print('firebaseLoginMessage ' + firebaseLoginMessage);

          if (firebaseLoginMessage == "success") {
            yield LoginSuccess();
            _authenticationBloc.add(UserLoggedIn(user: message['user']));
          }else{
            yield LoginError(error: "Failed to login");
          }
          // print("login to success dan login before yield" + jsonEncode(message['user']));
          // print("login to success dan login" + jsonEncode(message['user']));
          //  _authenticationBloc.add(UserLoggedIn(user:))
        }

        // print('message os returned');
        // print(message);
        // print('this line executed!');
      } catch (e) {
        // print('printing from catch');
        // print( jsonEncode(e));
        // print('error caught: $e');
        yield LoginFailure();
      }
    }
  }

  // LoginState _mapLoginSubmittedToState(

  // )
}
