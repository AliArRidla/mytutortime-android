import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:easy_localization/easy_localization.dart';


part 'teachercheckin_event.dart';
part 'teachercheckin_state.dart';


class TeachercheckinBloc extends Bloc<TeachercheckinEvent, TeachercheckinState> {

  final TeacherRepository _teacherRepository;
  
  TeachercheckinBloc({required TeacherRepository teacherRepository}) : _teacherRepository = teacherRepository, super(TeachercheckinInitial());

  @override
  Stream<TeachercheckinState> mapEventToState(
    TeachercheckinEvent event,
  ) async* {
    // TODO: implement mapEventToState

    if(event is InitialEvent){
      yield TeachercheckinLoading();
      yield CheckinListLoaded(event.checkinList);
    }

    if(event is EnableEnterPinButton){
      yield EnableEnterPinButtonState();
    }

    if(event is DisbaleEnterPinButton){
      yield DisableEnterPinButtonState();
    }

    if(event is proceedToPincode){
      yield ProceedToPinScreen();
    }


    if(event is EnterPinCode){
      // print('reached pincode bloc ');
      // print(event.passcode);

      yield PincodeProcessing();
      yield PincodeEntered(event.passcode);


      if(event.passcode.length == 6){
        yield PincodeValidating();
        //API call to check teacher pincode

        var response = await _teacherRepository.validateTeacherPin(event.passcode);

        if(response['status'] == "failed"){
          yield PincodeValidationError(response['message']);
        }else{
          yield PincodeValidationSuccessful();
        }
      }
    }


    if(event is PostAttendanceRecord){
        // print('reached teacher checkin bloc');
        // print(event.studentList);

        if(event.studentList.length > 0){
          // print('there are some students');
          // print(event.studentList.length);

          List<int> studentIds = [];
          event.studentList.forEach((student) {
            // print('the student id id: ${student.id}');
            studentIds.add(student.id);
          });

          if(event.temperatureList.length != event.studentList.length){
            yield PincodePageError('enter_pin_page.local_error_temprature_student_list_not_match'.tr());
          }else{
            var response = await _teacherRepository.postAttendanceRecord(studentIds, event.temperatureList, event.guestClass, event.isGuest);

            if(response['status'] == "failed"){
              yield PincodePageError(response['message']);
            }else{
              yield PostAttendanceRecordSuccessful(event.studentList.length);
            }

          }
        }else{
          // print('there are no students');
          yield PincodePageError('enter_pin_page.local_error_student_list_empty'.tr());
          
        }
        
        // print(event.temperatureList);
        // print(event.guestClass);
    }



    // if(event is OnChangingTemperature){
    //   // print('onchanging temperature is being called');

    //   // print(event.temperatureList);
    // }
  }
}
