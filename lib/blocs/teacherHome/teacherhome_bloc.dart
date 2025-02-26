import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'teacherhome_event.dart';
part 'teacherhome_state.dart';

class TeacherhomeBloc extends Bloc<TeacherhomeEvent, TeacherhomeState> {
  void refreshHomePage() {
    add(RefreshClassListGo());
  }

  final TeacherRepository _teacherRepository;

  // TeacherhomeBloc() : super(TeacherhomeInitial());
  TeacherhomeBloc({required TeacherRepository teacherRepository})
      : assert(teacherRepository != null),
        _teacherRepository = teacherRepository,
        super(TeacherhomeInitial());

  @override
  Stream<TeacherhomeState> mapEventToState(
    TeacherhomeEvent event,
  ) async* {
    // TODO: implement mapEventToState

    if (event is InitialTeacherHome) {
      yield TeacherhomeLoading();
    }

    // if (event is RefreshClassListGo) {
    //   yield TeacherhomeLoading();
    //   var response = await _teacherRepository.getTeacherClasses();
    //   // print('executing RefershClassList function');
    //   // print(response);

    //   //  if(response['status'] == "failed"){
    //   if (response['status'] == "failed") {
    //     yield TeacherhomeloadingError(response['message']);
    //   } else {
    //     List<dynamic> classListFinal = [];

    //     List<dynamic> classListPre =
    //         response['message'] != null ? response['message'].toList()! : [];

    //     List<dynamic> classList =
    //         classListPre.map((data) => Class.fromJson(data)).toList();
    //     yield TeacherhomeLoaded(classList);
    //   }
    // }
    if (event is RefreshClassListGo) {
      yield TeacherhomeLoading();
      try {        
        final response = await _teacherRepository.getTeacherClasses();
        // print(response);
        if (response['status'] == "failed") {
          yield TeacherhomeloadingError(response['message']);
        } else {
          final List<Class> classList = (response['message'] as List)
              .map((data) => Class.fromJson(data))
              .toList();
          // print("dari bloc " +
          //     response['message'][9]['class_name']['class_name']);
          yield TeacherhomeLoaded(classList);
        }
      } catch (e) {
        yield TeacherhomeloadingError(
            "An error occurred"); // Handle other errors here.
      }
    }
  }
}
