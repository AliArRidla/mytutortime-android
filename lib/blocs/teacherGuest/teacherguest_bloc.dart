import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';


part 'teacherguest_event.dart';
part 'teacherguest_state.dart';

class TeacherguestBloc extends Bloc<TeacherguestEvent, TeacherguestState> {
  final TeacherRepository _teacherRepository;


  // TeacherattendanceclassBloc({required TeacherRepository teacherRepository}) : _teacherRepository = teacherRepository, super(TeacherattendanceclassInitial());

  TeacherguestBloc({required TeacherRepository teacherRepository}) : _teacherRepository = teacherRepository, super(TeacherguestInitial());

  @override
  Stream<TeacherguestState> mapEventToState(
    TeacherguestEvent event,
  ) async* {
    // TODO: implement mapEventToState

    if(event is Initial){
      // print('page has loaded');
    }

    if(event is SearchStudent){
      // print('reached bloc and now // printing search keyword');
      // print(event.searchKeywords);
      // print('the class id is: ');
      // print(event.classId);
      yield TeacherguestLoading(); 
         var response = await _teacherRepository.searchGuestStudents(event.classId,event.searchKeywords);
        //fetch the student list for the class again
         if(response['status'] == "failed"){
          // yield TeacherhomeloadingError(response['message']);
          // yield TeacherattendanceclassError(response['message']);
            yield TeacherguestError(response['message']);
        }else{

          List<dynamic> studentListPre = response['message'].toList();
          
          // print('// printing class list');
          // print(studentListPre);

          List<dynamic> studentList = studentListPre.map((data) => Child.fromJson(data)).toList();
          
          // print('list of json is converted to list of objects here');
          // print(studentList); 

          // List<Map<int,dynamic>> studentsSelectedList = [];

          // List<bool> studentsSelectedList = [];
          // studentList.asMap().forEach((i,element) {
          //   studentsSelectedList.add(false);
          // });
          yield TeacherguestLoaded(studentList);
        }
    }
  }
}
