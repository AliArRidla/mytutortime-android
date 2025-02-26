import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'parentchatdetail_event.dart';
part 'parentchatdetail_state.dart';

class ParentmessagedetailBloc extends Bloc<ParentmessagedetailEvent, ParentmessagedetailState> {
  ParentmessagedetailBloc() : super(ParentmessagedetailInitial()) {
    on<ParentmessagedetailEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ParentmessagedetailFirstMessageSent>((event,emit) => _updateChatBoxId(emit, event.chatboxId));
    
  }


  Future<void> _updateChatBoxId(Emitter<ParentmessagedetailState> emit, chatboxId) async{
    emit(ParentmessagedetailChatboxIdUpdated(chatboxId));
  }
}
