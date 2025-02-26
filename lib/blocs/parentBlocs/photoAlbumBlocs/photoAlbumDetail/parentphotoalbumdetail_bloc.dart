import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'parentphotoalbumdetail_event.dart';
part 'parentphotoalbumdetail_state.dart';

class ParentphotoalbumdetailBloc extends Bloc<ParentphotoalbumdetailEvent, ParentphotoalbumdetailState> {
  final ParentRepository _parentRepository;

  ParentphotoalbumdetailBloc({required ParentRepository parentRepository}) : _parentRepository = parentRepository, super(ParentphotoalbumdetailInitial()) {
    // on<ParentphotoalbumdetailEvent>((event, emit) {
    //   // TODO: implement event handler
    // });

    on<ParentphotoalbumdetailSelectionModeOn>((event,emit) => emit(ParentphotoalbumdetailSelectionModeActivated()));

    on<ParentphotoalbumdetailSelectionModeOff>((event,emit) => emit(ParentphotoalbumdetailSelectionModeDeactivated()));

    on<ParentphotoalbumdetailUpdateSelection>((event,emit){
      emit(ParentphotoalbumdetailSelectionRefresh());
      emit(ParentphotoalbumdetailSelectionUpdated(event.selectedImages));
    });


  }
}
