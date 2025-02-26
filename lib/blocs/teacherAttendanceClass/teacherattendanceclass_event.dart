part of 'teacherattendanceclass_bloc.dart';

abstract class TeacherattendanceclassEvent extends Equatable {
  const TeacherattendanceclassEvent();

  @override
  List<Object> get props => [];
}

class Initial extends TeacherattendanceclassEvent {
  final int classId;
  Initial(this.classId);

  @override
  List<Object> get props => [];
}

class SelectStudentsFromList extends TeacherattendanceclassEvent {
  final List<Child> studentListData;
  final List<int> selectedStudents;
  final int selectedStudentItemId;
  final String selectedStudentItemStatus;

  SelectStudentsFromList(this.studentListData, this.selectedStudents,
      this.selectedStudentItemId, this.selectedStudentItemStatus);

  @override
  List<Object> get props => [
        studentListData,
        selectedStudents,
        selectedStudentItemId,
        selectedStudentItemStatus
      ];
}

class CancelSelectionMode extends TeacherattendanceclassEvent {
  final List<dynamic> studentListData;

  CancelSelectionMode(this.studentListData);
  List<Object> get props => [studentListData];
}

// class SelectStudentsUpdated extends TeacherattendanceclassEvent{
//   final List<bool> studentsSelectedList;
//   final int indexOfStudent;
//   final bool select;

//   SelectStudentsUpdated(this.studentsSelectedList,this.indexOfStudent,this.select);

//   @override
//   List<Object> get props => [studentsSelectedList,indexOfStudent, select];
// }

class StudentsCheckedInCompleted extends TeacherattendanceclassEvent {
  final int totalStudents;
  StudentsCheckedInCompleted(this.totalStudents);

  @override
  List<Object> get props => [totalStudents];
}


class CheckoutStudents extends TeacherattendanceclassEvent{
  final List<int> studentIds;
  final int classId;

  CheckoutStudents(this.studentIds, this.classId);

  @override
  List<Object> get props => [studentIds, classId];

}

class StudentsCheckoutCompleted extends TeacherattendanceclassEvent {
  final int totalStudents;
  StudentsCheckoutCompleted(this.totalStudents);

  @override
  List<Object> get props => [totalStudents];
}
