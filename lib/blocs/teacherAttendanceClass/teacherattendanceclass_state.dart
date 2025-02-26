part of 'teacherattendanceclass_bloc.dart';

abstract class TeacherattendanceclassState extends Equatable {
  const TeacherattendanceclassState();

  @override
  List<Object> get props => [];
}

class TeacherattendanceclassInitial extends TeacherattendanceclassState {}

class TeacherattendanceclassLoading extends TeacherattendanceclassState {}

class TeacherattendanceclassError extends TeacherattendanceclassState {
  final String error;

  TeacherattendanceclassError(this.error);

  @override
  List<Object> get props => [error];
}

class DataLoaded extends TeacherattendanceclassState {
  // final List<dynamic> studentList;
  final List<dynamic> studentList;
  // final List<bool> studentsSelectedList;
  final List<int> studentsSelectedList;
  final String firstSelection;

  DataLoaded(this.studentList, this.studentsSelectedList, this.firstSelection);

  @override
  List<Object> get props => [studentList, studentsSelectedList, firstSelection];
}

class StudentListSelectionUpdated extends TeacherattendanceclassState {
  // final List<int> selectedStudents;
  // final int selectedStudentItemId;
  // final String selectedStudentItemStatus;

  // StudentListSelectionUpdated(this.selectedStudents);
  StudentListSelectionUpdated();

  @override
  List<Object> get props => [];
}

class StudentSelectionModeCancelled extends TeacherattendanceclassState {}

// class StudentSelectionUpdated extends TeacherattendanceclassState{
//   final List<bool> studentsSelectedList;

//   StudentSelectionUpdated(this.studentsSelectedList);

//   @override
//   List<Object> get props => [studentsSelectedList];
// }

class StudentsCheckedInSuccessfull extends TeacherattendanceclassState {
  final int totalStudentCheckedIn;

  StudentsCheckedInSuccessfull(this.totalStudentCheckedIn);

  @override
  List<Object> get props => [totalStudentCheckedIn];
}


class StudentsCheckedOutSuccessfull extends TeacherattendanceclassState{
  final String message;

  StudentsCheckedOutSuccessfull(this.message);
  @override
  List<Object> get props => [message];
}
