import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'teachercreatenoticeselectclass_event.dart';
part 'teachercreatenoticeselectclass_state.dart';

class TeachercreatenoticeselectclassBloc extends Bloc<TeachercreatenoticeselectclassEvent, TeachercreatenoticeselectclassState> {
  final TeacherRepository _teacherRepository;


  TeachercreatenoticeselectclassBloc({required TeacherRepository teacherRepository}) : _teacherRepository = teacherRepository, super(TeachercreatenoticeselectclassInitial()) {
    on<TeachercreatenoticeselectclassEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<TeachercreatenoticeselectclassInit>((event,emit) => _loadClasses(emit));

    on<TeachercreatenoticeselectclassUpdateSelection>((event, emit) => _updateClassList(emit, event.selectedClasses));
  }

  // Future<void> _updateClassList(Emitter<CreatealbumselectclassState> emit, selectedClassList) async{

  Future<void> _updateClassList(Emitter<TeachercreatenoticeselectclassState> emit, selectedClassList) async{
    emit(TeachercreatenoticeselectclassListRefresh());
    emit(TeachercreatenoticeselectclassSelectionUpdated(selectedClassList));
  }

  Future<void> _loadClasses(Emitter<TeachercreatenoticeselectclassState> emit) async {

    emit(TeachercreatenoticeselectclassLoading());

    var response = await _teacherRepository.getTeacherClasses();
    // // print('executing RefershClassList function');
    // // print(response);

    if(response['status'] == "failed"){
        // yield TeacherhomeloadingError(response['message']);
        // yield ClassesLoadingError(response['message']);
        // emit(CreatealbumselectclassLoadingError(response['message']));

        emit(TeachercreatenoticeselectclassLoadingError(response['message']));
      }else{
        // // print('// printing from success condition');
        // // print(response['message']);
        List<dynamic> classListFinal = [];

        List<dynamic> classListPre = response['message'].toList();
        
        // print('// printing class list');
        // print(classListPre);

        List<dynamic> classList = classListPre.map((data) => Class.fromJson(data)).toList();
        
        // print('list of json is converted to list of objects here');
        // print(classList);

        emit(TeachercreatenoticeselectclassLoaded(classList));
        // yield(ClassesLoaded(classList));
      } 
  }
}
