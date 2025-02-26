import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'teacherattendanceclass_event.dart';
part 'teacherattendanceclass_state.dart';

class TeacherattendanceclassBloc
    extends Bloc<TeacherattendanceclassEvent, TeacherattendanceclassState> {
  final TeacherRepository _teacherRepository;

  TeacherattendanceclassBloc({required TeacherRepository teacherRepository})
      : _teacherRepository = teacherRepository,
        super(TeacherattendanceclassInitial());

  // TeacherattendanceBloc({required TeacherRepository teacherRepository}) :assert(teacherRepository != null),
  // _teacherRepository = teacherRepository, super(TeacherattendanceInitial());

  @override
  Stream<TeacherattendanceclassState> mapEventToState(
    TeacherattendanceclassEvent event,
  ) async* {
    // TODO: implement mapEventToState

    if (event is Initial) {
      // print('teacher attendance class bloc initial event is triggered');
      // print('the class id is  from:');
      // print(event.classId);

      yield TeacherattendanceclassLoading();
      var response =
          await _teacherRepository.getClassStudentList(event.classId);
      //fetch the student list for the class again
      if (response['status'] == "failed") {
        // yield TeacherhomeloadingError(response['message']);
        yield TeacherattendanceclassError(response['message']);
      } else {
        // print('// printing from success condition');
        // // print(response['message']);
        // List<dynamic> classListFinal = [];
        // // print(response['message']);

        List<dynamic> studentListPre = [];
        if (response['message'] != null) {
          studentListPre = response['message'].toList();
        }

        // print('// printing class list');
        // print(studentListPre);

        List<dynamic> studentList =
            studentListPre.map((data) => Child.fromJson(data)).toList();

        // print('list of json is converted to list of objects here');
        // print(studentList);

        // List<Map<int,dynamic>> studentsSelectedList = [];

        // List<bool> studentsSelectedList = [];
        List<int> studentsSelectedList = [];
        // studentList.asMap().forEach((i,element) {
        //   studentsSelectedList.add(false);
        // });

        // studentList.insert(0, "extra-prepend");

        yield (DataLoaded(studentList, studentsSelectedList, 'none'));
        // yield(ClassesLoaded(classList));
      }
    }

    //long press selection
    if (event is SelectStudentsFromList) {
      // print('SelectStudentsFromList event - reached bloc!');
      // print('selected student id: ');
      // print(event.selectedStudentItemId);

      if (event.selectedStudents.length >= 1) { 
      } else {
        // print('this is the first selection and the id id is :');
        // print(event.selectedStudentItemId);
        // print('the first selection status is ++++====');
        // print(event.selectedStudentItemStatus);
        // // print('overall selected student list:');
        // // print(event.selectedStudents);
      }

      // print(event.selectedStudentItemId);
      // print('overall selected student list:');
      // print(event.selectedStudents);

      List<int> selectedStudentList = event.selectedStudents;
      String selectedStudentStatus = event.selectedStudentItemStatus;
      int selectedStudentItemid = event.selectedStudentItemId;

      if(selectedStudentList.contains(selectedStudentItemid)){
        selectedStudentList.remove(selectedStudentItemid);
      }else{
      selectedStudentList.add(selectedStudentItemid);

      }
      selectedStudentStatus = selectedStudentStatus;
      // yield(StudentListSelectionUpdated(selectedStudentList));
      yield StudentListSelectionUpdated();
      yield (DataLoaded(event.studentListData, selectedStudentList,
          event.selectedStudentItemStatus));
    }

    if (event is CancelSelectionMode) {
      List<int> selectedStudentList = [];
      yield StudentSelectionModeCancelled();
      yield (DataLoaded(event.studentListData, selectedStudentList, 'none'));
    }

    if(event is CheckoutStudents){

      // print('reached bloc for CheckoutStudents');
      // print('the checkout student list is: ');
      // print(event.studentIds);
      // print(event.classId);

      var response = await _teacherRepository.postCheckoutAttendanceRecord(event.studentIds,event.classId);
      
      if(response['status'] == "failed") {
        // print('checkout failed!');
      }else{
        // print('checkout successful');
        // print(response['message']);
        yield(StudentsCheckedOutSuccessfull(response['message']));
      }
    }
    // if(event is SelectStudentsUpdated){
    //     List<bool> studentsSelectedList = [];

    //     event.studentsSelectedList.asMap().forEach((key, value) {

    //         studentsSelectedList.add(false);
    //         if(event.indexOfStudent == key){
    //           if(event.select == true){
    //             studentsSelectedList.add(true);
    //           }
    //         }else{
    //           studentsSelectedList.add(false);
    //         }
    //     });
    //   yield(StudentSelectionUpdated(studentsSelectedList));
    // }

    if (event is StudentsCheckedInCompleted) {
      // print('StudentsCheckedInCompleted event is called successfully --------teacherattendanceclass bloc');
      yield (StudentsCheckedInSuccessfull(event.totalStudents));
    }
  }
}
