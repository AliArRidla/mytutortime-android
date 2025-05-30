import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/blocs/languagecubit/language_switch_cubit.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/models/newChild.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:easy_localization/easy_localization.dart';

part 'createalbumselectstudent_event.dart';
part 'createalbumselectstudent_state.dart';

class CreatealbumselectstudentBloc
    extends Bloc<CreatealbumselectstudentEvent, CreatealbumselectstudentState> {
  final TeacherRepository _teacherRepository;

  CreatealbumselectstudentBloc({required TeacherRepository teacherRepository})
      : _teacherRepository = teacherRepository,
        super(CreatealbumselectstudentInitial()) {
    // on<CreatealbumselectstudentEvent>((event, emit) {
    //   // TODO: implement event handler
    // });
    // on<CreatealbumselectstudentEventInitial>(
    //     (event, emit) => _getStudents(emit, event.selectedStudentList));

     on<CreatealbumselectstudentEventInitialWithClass>(
        (event, emit) => _getStudents(emit, event.selectedClasses));

    on<CreatealbumselectstudentUpdateSelectionEvent>(
        (event, emit) => _updateStudentList(emit, event.selectedStudent));

    on<CreatealbumselectstudentCreateAlbum>(
      (event, emit) => _createAlbum(
        emit,
        event.albumName,
        event.imagePathList,
        event.coverImageIndex,
        event.selectedClassList,
        event.selectedStudentList,
      ),
    );
  }

  Future<void> _updateStudentList(Emitter<CreatealbumselectstudentState> emit,
      selectedStudentList) async {
    emit(CreatealbumselectstudentListRefresh());    
    emit(CreatealbumselectstudentListUpdated(selectedStudentList));
  }

  Future<void> _createAlbum(
    Emitter<CreatealbumselectstudentState> emit,
    String albumName,
    List<String> imageList,
    int coverImageIndex,
    List<int> classList,
    List<int> studentList,
  ) async {
    emit( CreatealbumselectstudentListCreateAlbumLoading());

    String errorMsg = "";

    if (albumName == '') {
      errorMsg += 'teacher_photo_album_flow.validation_album_name'.tr();
    }

    if (imageList.length < 1) {
      errorMsg += 'teacher_photo_album_flow.validation_image'.tr();
    }

    if (classList.length < 1) {
      errorMsg += 'teacher_photo_album_flow.validation_class'.tr();
    }

    if (errorMsg != '') {
      emit(CreatealbumselectstudentListCreateAlbumError(errorMsg));
    } else {
      // emit(noissuesandcancreateanalbum)
      // emit(CreatealbumselectClassListCreateAlbumError('there is no issue with the form data'));
      //proceed with API call

      var response = await _teacherRepository.createAlbum(
          albumName, imageList, coverImageIndex, classList, studentList);

      if (response['status'] == "failed") {
        // yield TeacherhomeloadingError(response['message']);
        // yield TeacherattendanceclassError(response['message']);
        // yield TeacherguestError(response['message']);
        emit(CreatealbumselectstudentListCreateAlbumError(response['message']));
      } else {
        // List<dynamic> studentListPre = response['message'].toList();

        // // print('// printing class list');
        // // print(studentListPre);

        // List<dynamic> studentList = studentListPre.map((data) => Child.fromJson(data)).toList();

        // // print('list of json is converted to list of objects here');
        // // print(studentList);

        // // List<Map<int,dynamic>> studentsSelectedList = [];

        // // List<bool> studentsSelectedList = [];
        // // studentList.asMap().forEach((i,element) {
        // //   studentsSelectedList.add(false);
        // // });
        // yield TeacherguestLoaded(studentList);

        emit(CreatealbumselectstudentListCreateAlbumSuccessful());
      }
    }
    // imageList.forEach((image){

    // });
  }

  Future<void> _getStudents(Emitter<CreatealbumselectstudentState> emit, selectedStudentList) async {
       emit(CreatealbumselectstudentLoading());

    // Future.delayed(Duration(seconds: 1));
    // var response = await _teacherRepository.getAllStudentList();
    var response = await _teacherRepository.getAllStudentListByClass(selectedStudentList);
    
    // print('executing RefershClassList function');
    // print(response);

    //  if(response['status'] == "failed"){
    if (response['status'] == "failed") {
      // yield TeacherhomeloadingError(response['message']);
      // yield ClassesLoadingError(response['message']);
      emit(CreatealbumselectstudentLoadingError(response['message']));
    } else {
      // // print('// printing from success condition');
      // // print(response['message']);
      // List<dynamic> studentListFinal = [];

      List<dynamic> studentListPre = response['message'].toList();

      // print('// printing class list');
      // print(classListPre);

      List<dynamic> studentList =
          studentListPre.map((data) => NewChild.fromJson(data)).toList();

      // print('Raw JSON data:');
      // print(studentListPre.first);
      // print(studentList.first);

      emit(CreatealbumselectstudentLoaded(studentList));
      // yield(ClassesLoaded(classList));
    }
    
  }

}
