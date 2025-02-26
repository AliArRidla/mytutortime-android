import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'albumdetail_event.dart';
part 'albumdetail_state.dart';

class AlbumdetailBloc extends Bloc<AlbumdetailEvent, AlbumdetailState> {
  final TeacherRepository _teacherRepository;

  AlbumdetailBloc({required TeacherRepository teacherRepository}) : _teacherRepository = teacherRepository, super(AlbumdetailInitial()) {
    on<AlbumdetailEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<AlbumdetailEventDeleteAlbum>((event, emit) => _deleteAlbum(emit,event.albumId));
  }

   Future<void> _deleteAlbum(Emitter<AlbumdetailState> emit, int albumId) async{

     // print('reached bloc function......');
     // print('album id is: ');
     // print(albumId);

     var response = await _teacherRepository.deleteAlbum(albumId);
     if(response['status'] == "failed"){
          // yield TeacherhomeloadingError(response['message']);
          // yield ClassesLoadingError(response['message']);
          // emit(AlbumlistingLoadingError(response['message']));
        emit(AlbumdetailDeleteFailed(response['message']));
      }else{

        emit(AlbumdetailDeleteSuccessful());
  
      } 

   }
}
