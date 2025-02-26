import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/blocs/languagecubit/language_switch_cubit.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:easy_localization/easy_localization.dart';

part 'createalbumselectclass_event.dart';
part 'createalbumselectclass_state.dart';

class CreatealbumselectclassBloc
    extends Bloc<CreatealbumselectclassEvent, CreatealbumselectclassState> {
  final TeacherRepository _teacherRepository;

  CreatealbumselectclassBloc({required TeacherRepository teacherRepository})
      : _teacherRepository = teacherRepository,
        super(CreatealbumselectclassInitial()) {
    // on<CreatealbumselectclassEvent>((event, emit) {
    //   // TODO: implement event handler
    // });
    on<CreatealbumselectclassEventInitial>((event, emit) => _getClasses(emit));

    on<CreatealbumselectclassUpdateSelectionEvent>(
        (event, emit) => _updateClassList(emit, event.selectedClasses));

    on<CreatealbumselectclassCreateAlbum>((event, emit) => _createAlbum(
        emit,
        event.albumName,
        event.imagePathList,
        event.coverImageIndex,
        event.selectedClassList));
  }

  Future<void> _updateClassList(
      Emitter<CreatealbumselectclassState> emit, selectedClassList) async {
    emit(CreatealbumselectclassListRefresh());
    emit(CreatealbumselectclassListUpdated(selectedClassList));
  }

  Future<void> _createAlbum(
      Emitter<CreatealbumselectclassState> emit,
      String albumName,
      List<String> imageList,
      int coverImageIndex,
      List<int> classList) async {
    emit(CreatealbumselectClassListCreateAlbumLoading());
    // print('reached _createAlbum function in the bloc ');

    // print('the album name is: ');
    // print(albumName);

    // print('selected image list');
    imageList.forEach((image) {
      // print('- $image');
    });

    // print('selected classList');
    classList.forEach((classId) {
      // print('- $classId');
    });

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
      emit(CreatealbumselectClassListCreateAlbumError(errorMsg));
    } else {
      // emit(noissuesandcancreateanalbum)
      // emit(CreatealbumselectClassListCreateAlbumError('there is no issue with the form data'));
      //proceed with API call

      var response = await _teacherRepository.createAlbum(
          albumName, imageList, coverImageIndex, classList, []);

      if (response['status'] == "failed") {
        // yield TeacherhomeloadingError(response['message']);
        // yield TeacherattendanceclassError(response['message']);
        // yield TeacherguestError(response['message']);
        emit(CreatealbumselectClassListCreateAlbumError(response['message']));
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

        emit(CreatealbumselectClassListCreateAlbumSuccessful());
      }
    }
    // imageList.forEach((image){

    // });
  }

  Future<void> _getClasses(Emitter<CreatealbumselectclassState> emit) async {
    //load teacher's classes
    emit(CreatealbumselectclassLoading());

    // Future.delayed(Duration(seconds: 1));
    var response = await _teacherRepository.getTeacherClasses();
    // print('executing RefershClassList function');
    // print(response);

    //  if(response['status'] == "failed"){
    if (response['status'] == "failed") {
      // yield TeacherhomeloadingError(response['message']);
      // yield ClassesLoadingError(response['message']);
      emit(CreatealbumselectclassLoadingError(response['message']));
    } else {
      // // print('// printing from success condition');
      // // print(response['message']);
      List<dynamic> classListFinal = [];

      List<dynamic> classListPre = response['message'].toList();

      // print('// printing class list');
      // print(classListPre);

      List<dynamic> classList =
          classListPre.map((data) => Class.fromJson(data)).toList();

      // print('list of json is converted to list of objects here');
      // print(classList[0]);

      emit(CreatealbumselectclassLoaded(classList));
      // yield(ClassesLoaded(classList));
    }
  }
}
