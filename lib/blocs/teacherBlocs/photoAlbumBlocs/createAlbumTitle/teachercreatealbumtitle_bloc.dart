import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'teachercreatealbumtitle_event.dart';
part 'teachercreatealbumtitle_state.dart';

class TeachercreatealbumtitleBloc extends Bloc<TeachercreatealbumtitleEvent, TeachercreatealbumtitleState> {
  TeachercreatealbumtitleBloc() : super(TeachercreatealbumtitleInitial()) {
    on<TeachercreatealbumtitleEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<TeachercreatealbumtitleChanged>((event,emit) => _albumTitleUpdated(emit,event.albumTitle));
  }


   Future<void> _albumTitleUpdated(Emitter<TeachercreatealbumtitleState> emit, String title) async {

     emit(TeachercreatealbumtitleUpdated(title));
   }


}
