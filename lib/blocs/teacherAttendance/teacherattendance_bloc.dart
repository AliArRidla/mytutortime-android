import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/repositories/attendance_repository.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'teacherattendance_event.dart';
part 'teacherattendance_state.dart';

class TeacherattendanceBloc
    extends Bloc<TeacherattendanceEvent, TeacherattendanceState> {
  // final AttendanceRepository _attendanceRepository;
  // final AttendanceRepository _attendanceRepository;
  final TeacherRepository _teacherRepository;

  // TeacherattendanceBloc({required AttendanceRepository attendanceRepository}) : assert(attendanceRepository != null), _attendanceRepository = attendanceRepository, super(TeacherattendanceInitial());

  TeacherattendanceBloc({required TeacherRepository teacherRepository})
      : assert(teacherRepository != null),
        _teacherRepository = teacherRepository,
        super(TeacherattendanceInitial());

// AccountsettingsBloc({
//   required AuthenticationRepository authenticationRepository,
//   required AuthenticationBloc authenticationBloc
//   })
//    : assert(authenticationRepository != null),
//    assert(authenticationBloc != null),
//   _authenticationRepository = authenticationRepository,
//   _authenticationBloc = authenticationBloc,
//    super(AccountsettingsInitial());

  @override
  Stream<TeacherattendanceState> mapEventToState(
    TeacherattendanceEvent event,
  ) async* {
    // TODO: implement mapEventToState

    if (event is InitialTeacherAttendance) {
      yield ClassesLoading();
    }

    if (event is RefreshClassList) {
      yield ClassesLoading();

      var response = await _teacherRepository.getTeacherClasses();
      // print("************** harusnya ke update **************");
      // print('executing RefershClassList function');
      // print(response);

      //  if(response['status'] == "failed"){
      if (response['status'] == "failed") {
        // yield TeacherhomeloadingError(response['message']);
        yield ClassesLoadingError(response['message']);
      } else {
        List<dynamic> classListFinal = [];

        List<dynamic> classListPre =
            response['message'] != null ? response['message'].toList() : [];
        List<dynamic> classList =
            classListPre.map((data) => Class.fromJson(data)).toList();

        // print(
        //     "dari bloc " + response['message'][9]['class_name']['class_name']);
        yield (ClassesLoaded(classList));
      }
    }
  }
}
