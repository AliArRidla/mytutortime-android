import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'albumlisting_event.dart';
part 'albumlisting_state.dart';

class AlbumlistingBloc extends Bloc<AlbumlistingEvent, AlbumlistingState> {
  final TeacherRepository _teacherRepository;

  AlbumlistingBloc({required TeacherRepository teacherRepository})
      : _teacherRepository = teacherRepository,
        super(AlbumlistingInitial()) {
    on<AlbumlistingEventInit>((event, emit) => _loadAlbumlisting(emit));
  }

  Future<void> _loadAlbumlisting(Emitter<AlbumlistingState> emit) async {
    emit(AlbumlistingLoading());

    var response = await _teacherRepository.getTeacherAlbums();
    // print('executing RefershClassList function');
    // print(response);
    if (response['status'] == "failed") {
      emit(AlbumlistingLoadingError(response['message']));
    } else {
      // print('// printing from success condition');
      List<dynamic> data = response['message'].toList();
      emit(AlbumlistingLoaded(data));
    }
  }
}
