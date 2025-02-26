import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'teachercreatenoticeform_event.dart';
part 'teachercreatenoticeform_state.dart';

class TeachercreatenoticeformBloc
    extends Bloc<TeachercreatenoticeformEvent, TeachercreatenoticeformState> {
  final TeacherRepository _teacherRepository;

  TeachercreatenoticeformBloc({required teacherRepository})
      : _teacherRepository = teacherRepository,
        super(TeachercreatenoticeformInitial()) {
    on<TeachercreatenoticeformEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<TeachercreatenoticeUpdateformFields>((event, emit) =>
        _formFieldsUpdated(emit, event.title, event.description));

    on<TeachercreatenoticeUpdateImageList>(
        (event, emit) => _updateImageSelection(emit, event.selectedImagePaths));

    on<TeachercreatenoticeFileSelectionUpdated>(
        (event, emit) => _updateFileSelection(emit, event.file));

    on<TeachercreatenoticeSubmit>((event, emit) => _submitNoticeForm(
        emit,
        event.title,
        event.description,
        event.imageList,
        event.file,
        event.classList));
  }

  Future<void> _formFieldsUpdated(
      Emitter<TeachercreatenoticeformState> emit, title, description) async {
    emit(TeachercreatenoticeformRefreshState());
    emit(TeachercreatenoticeformFieldsUpdated(title, description));
  }

  Future<void> _updateImageSelection(
      Emitter<TeachercreatenoticeformState> emit, imageList) async {
    emit(TeachercreatenoticeformRefreshState());
    emit(TeachercreatenoticeformImageListUpdated(imageList));
  }

  Future<void> _updateFileSelection(
      Emitter<TeachercreatenoticeformState> emit, file) async {
    emit(TeachercreatenoticeformRefreshState());
    emit(TeachercreatenoticeformFileUpdated(file));
  }

  Future<void> _submitNoticeForm(Emitter<TeachercreatenoticeformState> emit,
      title, desc, imageList, file, classList) async {
    emit(TeachercreatenoticeformSubmissionLoading());
    // Future.delayed(Duration(seconds: 3));
    await Future.delayed(Duration(seconds: 2));

    var response = await _teacherRepository.postNotice(
        title, desc, imageList, file, classList);

    if (response['status'] == "failed") {
      // emit(CreatealbumselectClassListCreateAlbumError(response['message']));
      emit(TeachercreatenoticeformSubmissionError(response['message']));
    } else {
      emit(TeachercreatenoticeformSubmissionSuccessful());
      // emit(CreatealbumselectClassListCreateAlbumSuccessful());
    }
  }
}
