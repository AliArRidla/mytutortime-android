import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'createalbumcover_event.dart';
part 'createalbumcover_state.dart';

class CreatealbumcoverBloc extends Bloc<CreatealbumcoverEvent, CreatealbumcoverState> {
  CreatealbumcoverBloc() : super(CreatealbumcoverInitial()) {
    on<CreatealbumcoverEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<CreatealbumcoverSelectionUpdated>((event,emit) => _updatedSelection(emit,event.selectedImageIndexList));
  }


  Future<void> _updatedSelection(Emitter<CreatealbumcoverState> emit, selectedImageIndexList) async{
    // print('_updatedSelection function in the bloc');
    // // print('the image index is $imageIndex');
    emit(CreatealbumcoverUpdated(selectedImageIndexList));
  }
 }
