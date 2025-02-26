import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:easy_localization/easy_localization.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  final AuthenticationRepository _authenticationRepository;

  ResetPasswordBloc({required authenticationRepository}) : _authenticationRepository = authenticationRepository, 
  super(ResetPasswordInitial());

  

  @override
  Stream<ResetPasswordState> mapEventToState(
    ResetPasswordEvent event,
  ) async* {

    if(event is UpdatePasswordEvent){
      //call repository
      yield ResetPasswordLoading();
      var response = await _authenticationRepository.updatePassword(oldPassword: event.oldPassword, newPassword: event.newPassword);

      if(response['status'] == "failed"){
        // print('// printing from the bloc');
        // print(response['message']);
        yield ResetPasswordFailed(response['message']);
      }else{
        // print('// printing from the bloc else');
        // print(response['message']);
        yield ResetPasswordSuccessful(response['message']);

      }
    }

    if(event is FieldsChangedEvent){

      // print('ResetPasswordBloc is called now');
      if(event.oldPassword != '' && event.newPassword != '' && event.confirmNewPassword != ''){
        if(event.newPassword == event.confirmNewPassword){
          if(event.newPassword.length >= 8){
            if(event.newPassword == event.oldPassword){
              yield DisableResetButton();
              yield InputError('account_reset_password_page.error_newpassword_same_as_old_password'.tr());
            }else{
              yield EnableResetButton();
            }
          }else{
            yield DisableResetButton();
            yield InputError('account_reset_password_page.error_minimum_8_characters'.tr());
          }
        }else{
          yield DisableResetButton();
          yield InputError('account_reset_password_page.error_passwords_dont_match'.tr());

        }
      }else{
        yield DisableResetButton();
        yield InputError('account_reset_password_page.error_all_required'.tr());
      }
    }

   
  }
}
