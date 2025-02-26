import 'dart:convert';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'parentattendance_event.dart';
part 'parentattendance_state.dart';

class ParentattendanceBloc
    extends Bloc<ParentattendanceEvent, ParentattendanceState> {
  final ParentRepository _parentRepository;

  ParentattendanceBloc({required parentRepository})
      : _parentRepository = parentRepository,
        super(ParentattendanceInitial()) {
    // on<ParentattendanceEvent>((event, emit) {
    //   // TODO: implement event handler
    // });
    List<int> selectedstudents = [];
    List<int> selectedstudentsname = [];
    on<Initial>((event, emit) => _loadChildrenData(emit));

    on<SelectStudent>((event, emit) => _selectStudent(
        emit,
        event.selectedStudents,
        event.selectedName,
        event.id,
        event.name,
        event.status));

    on<UnSelectStudent>((event, emit) => _unSelectStudent(
        emit,
        event.selectedStudents,
        event.selectedName,
        event.id,
        event.name,
        event.status));
  }

  Future<void> _loadChildrenData(Emitter<ParentattendanceState> emit) async {
    emit(ParentattendanceStudentsLoading());

    await Future.delayed(Duration(seconds: 1));
    // print('reached bloc _loadchildrenData function');
    var data = await _parentRepository.getChildren();
    // var data2 = await _parentRepository.getTokenStripe();

    if (data != null) {
      // print('the data is ');
      // print(data['data']);

      if (data['status'] == "success") {
        List<Child> children = [];
        // List<int> selectedChildren = selectedStudentList;

        // selectedChildren.add(addStudentId);

        data['data'].forEach((kid) => children.add(Child.fromJson(kid)));

        // print('final children');
        // print(children);

        emit(ParentattendanceStudentsLoaded(children));
      } else {
        emit(ParentattendanceStudentsLoadError(data['message']));
      }
    } else {
      //  print('datas is null');
      emit(ParentattendanceStudentsLoadError(data['message']));
    }
  }

  Future<void> _selectStudent(Emitter<ParentattendanceState> emit,
      selectedStudents, selectedNames, studentId, studentName, status) async {
    // print('selecting students');
    List<int> selectedChildren = selectedStudents;
    List<String> selectedName = selectedNames;

    if (!selectedChildren.contains(studentId)) {
      selectedChildren.add(studentId);
    }

    if (!selectedName.contains(studentName)) {
      selectedName.add(studentName);
    }

    //  print(selectedChildren);

    emit(ParentattendanceStudentSelectedUpdated(
        selectedChildren, selectedName, status));
    emit(ParentattendanceResetState());
  }

  Future<void> _unSelectStudent(Emitter<ParentattendanceState> emit,
      selectedStudents, selectedNames, studentId, studentName, status) async {
    // print('selecting students');
    List<int> selectedChildren = selectedStudents;
    List<String> selectedName = selectedNames;

    if (selectedChildren.contains(studentId)) {
      // selectedChildren.add(studentId);
      selectedChildren.remove(studentId);
    }

    if (selectedName.contains(studentName)) {
      selectedName.remove(studentName);
    }

    //  print(selectedChildren);

    emit(ParentattendanceStudentSelectedUpdated(
        selectedChildren, selectedName, status));
    emit(ParentattendanceResetState());
  }
}
