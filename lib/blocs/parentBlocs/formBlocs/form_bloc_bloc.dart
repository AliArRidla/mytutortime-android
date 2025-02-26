import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'form_bloc_event.dart';
part 'form_bloc_state.dart';

class FormBlocBloc extends Bloc<FormBlocEvent, FormBlocState> {
  final ParentRepository _parentRepository;
  FormBlocBloc({required parentRepository})
      : _parentRepository = parentRepository,
        super(FormBlocInitial()) {
    on<FormBlocEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<FormSendingEvent>((event, emit) => _formPost(emit, event.formId, event.data));
  }

  Future<void> _formPost(Emitter<FormBlocState> emit, formId, data) async {
    // print("reach form post bloc");
    // when one klik while loading
    // emit()
    var response = await _parentRepository.postFormNotice(formId, data);
    if (response['status'] != 'success') {
      // error
      String errorMsg = "Fail to send the form";
      emit(FormBlocError(errorMsg));
    } else {
      // complete
      String successMsg = "Your form succeed send";
      emit(FormBlocSuccess(successMsg));
    }
  }
}
