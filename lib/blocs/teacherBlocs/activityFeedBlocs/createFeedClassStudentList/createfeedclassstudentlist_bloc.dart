import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'createfeedclassstudentlist_event.dart';
part 'createfeedclassstudentlist_state.dart';

class CreatefeedclassstudentlistBloc extends Bloc<CreatefeedclassstudentlistEvent, CreatefeedclassstudentlistState> {
  final TeacherRepository _teacherRepository;
  
  CreatefeedclassstudentlistBloc({required teacherRepository}) : _teacherRepository = teacherRepository, super(CreatefeedclassstudentlistInitial()) {
    // on<CreatefeedclassstudentlistEvent>((event, emit) {
    //   // TODO: implement event handler
    // });
    on<CreatefeedclassstudentlistEventInitial>((event,emit){
      emit(CreatefeedclassstudentlistInitial());
    });

    on<CreatefeedclassstudentlistSelect>((event,emit) => _selectStudents(emit,event.allStudentList, event.selectedStudents));

    // on<CreatefeedclassstudentlistaddGuest>((event,emit) => _addGuestStudent(emit, event.selectedStudents, event.guestStudentList));
  }

   Future<void> _selectStudents(Emitter<CreatefeedclassstudentlistState> emit,List<dynamic> allStudentList, List<int> selectedStudents) async{
     emit(CreatefeedclassstudentSelectionProcessing());
     // print('reached _selectAllStudents function in the bloc');
     // print('the selected students are: ');
     // print(selectedStudents);


     // print('all the student data');
     // print(allStudentList);
      // emit(CreatefeedclassstudentSelectionUpdated(selectedStudents, guestList));
      emit(CreatefeedclassstudentSelectionUpdated(allStudentList,selectedStudents));
   }

  // Future<void> _addGuestStudent(Emitter<CreatefeedclassstudentlistState> emit, List<int> selectedStudents, List<Child> guestStudentList) async{

  //   // print('reached _addGuestStudent function in bloc');


  //   // print('all selected students ');
  //   // print(selectedStudents);

  //   // print('the guest students to be added');
  //   // print(guestStudentList);

  //   emit(CreatefeedclassstudentSelectionProcessing());

  // }

}
