import 'dart:collection';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'parentnoticeboardlising_event.dart';
part 'parentnoticeboardlising_state.dart';

class ParentnoticeboardlisingBloc
    extends Bloc<ParentnoticeboardlisingEvent, ParentnoticeboardlisingState> {
  final ParentRepository _parentRepository;

  ParentnoticeboardlisingBloc({required parentRepository})
      : _parentRepository = parentRepository,
        super(ParentnoticeboardlisingInitial()) {
    on<ParentnoticeboardlisingEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ParentnoticeboardlisingInitEvent>((event, emit) => _getNotices(emit));

    on<ParentnoticeboardlisingForm>(
        (event, emit) => _forms(emit, event.formId));
  }

  Future<void> _getNotices(Emitter<ParentnoticeboardlisingState> emit) async {
    emit(ParentnoticeboardlistingLoading());

    await Future.delayed(Duration(seconds: 1));
    // print('printing from the bloc');

    var response = await _parentRepository.getNotices(0);

    // print(response);

    if (response['status'] == "failed") {
      // emit(TeachernoticeboardlistingLoadingError(response['message']));
      emit(ParentnoticeboardlistingLoadingError(response['message']));
    } else {
      List<dynamic> noticeDataList = response['data'].toList();
      emit(ParentnoticeboardlistingLoaded(noticeDataList));
    }
  }

  Future<void> _forms(
      Emitter<ParentnoticeboardlisingState> emit, formId) async {
    // print('reached bloc _forms...');
    emit(ParentnoticeboardlistingLoading());
    // print(formId);
    // print(_parentRepository.getForm(formId));
    var response = await _parentRepository.getForm(formId);
    if (response == null) {
      // print(response);
      emit(ParentnoticeboardlistingLoadingError("error to get data form"));
    } else {
      emit(ParentnoticeboardlistingLoadedForm(response));
    }
  }
}
