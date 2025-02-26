part of 'teacherguest_bloc.dart';

abstract class TeacherguestEvent extends Equatable {
  const TeacherguestEvent();

  @override
  List<Object> get props => [];
}



// class SelectStudentsUpdated extends TeacherattendanceclassEvent{
//   final List<bool> studentsSelectedList;
//   final int indexOfStudent;
//   final bool select;

//   SelectStudentsUpdated(this.studentsSelectedList,this.indexOfStudent,this.select);

//   @override
//   List<Object> get props => [studentsSelectedList,indexOfStudent, select];
// }
class Initial extends TeacherguestEvent{}

class SearchStudent extends TeacherguestEvent{
  final String searchKeywords;
  final int classId;

  SearchStudent(this.classId,this.searchKeywords);

  @override
  List<Object> get props => [classId,searchKeywords];
}