import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

import 'dart:async'; // Add this import statement

part 'createfeedaddguest_event.dart';
part 'createfeedaddguest_state.dart';

class CreatefeedaddguestBloc
    extends Bloc<CreatefeedaddguestEvent, CreatefeedaddguestState> {
  final TeacherRepository _teacherRepository;

  CreatefeedaddguestBloc({required teacherRepository})
      : _teacherRepository = teacherRepository,
        super(CreatefeedaddguestInitial()) {
    on<CreatefeedaddguestSearchStudents>(
        (event, emit) => _searchStudents(emit, event.classId, event.keyword));
  }

  Future<void> _searchStudents(Emitter<CreatefeedaddguestState> emit,
      int classId, String keyword) async {
    emit(CreatefeedaddguestListLoading());
    var response =
        await _teacherRepository.searchGuestStudents(classId, keyword);
    if (response['status'] == "failed") {
      emit(CreatefeedaddguestListLoadingError(response['message']));
    } else {
      List<dynamic> studentListPre = response['message'].toList();
      List<dynamic> studentList =
          studentListPre.map((data) => Child.fromJson(data)).toList();
      emit(CreatefeedaddguestListLoaded(studentList));
    }
  }
}
