import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import 'package:mytutortime/blocs/authentication/authentication_bloc.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:mytutortime/screens/authentication/forgot_password.dart';

// part 'forgotpassword_event.dart';
// part 'forgotpassword_state.dart';

import 'forgotpassword_event.dart';
import 'forgotpassword_state.dart';

class ForgotpasswordBloc extends Bloc<ForgotpasswordEvent, ForgotpasswordState> {

  final AuthenticationRepository _authenticationRepository;
  final AuthenticationBloc _authenticationBloc;

  // ForgotpasswordBloc() : super(ForgotpasswordInitial());


  ForgotpasswordBloc(
      {required AuthenticationRepository authenticationRepository,
      required AuthenticationBloc authenticationBloc})
      : assert(authenticationRepository != null),
        assert(authenticationBloc != null),
        _authenticationRepository = authenticationRepository,
        _authenticationBloc = authenticationBloc,
        super(ForgotpasswordInitial());

  @override
  Stream<ForgotpasswordState> mapEventToState(
    ForgotpasswordEvent event,
  ) async* {
    // TODO: implement mapEventToState
    if(event is ForgotpasswordResetButton){
      yield* _forgotPasswordResetToState(event);
    }

    // if(event is ForgotPasswordS){
    //   yield* _forgotPasswordResetToState(event);
    // }

    // if(event is ForgotpasswordError){
    //   yield* _forgotpasswordErrorToState(event);
    // }
  }

    Stream<ForgotpasswordState> _forgotPasswordResetToState(
      ForgotpasswordEvent event) async* {
        if(event is ForgotpasswordResetButton){

            // print('reached forgotpassword bloc _forgotPasswordResetToState function');

            yield ForgotpasswordLoading();

            var message = await this._authenticationRepository.resetPassword(email: event.email);

            // if(message['status'] != "success"){
            if(message['status'] != "successful"){
              // yield* _forgotpasswordErrorToState(message['error']);

              // yield ForgotpasswordError(error: message['error']);
              yield ForgotpasswordError(error: message['message']);

            }else{
              yield ForgotpasswordSuccessful();
              // print('reset password successful yielded');

            }

        }

      }

      // Stream<ForgotpasswordState> _forgotpasswordErrorToState(error) async*{
      //     yield ForgotpasswordError(error: error);
      // }


}
