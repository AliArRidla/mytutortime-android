part of 'teacherattendance_bloc.dart';

abstract class TeacherattendanceEvent extends Equatable {
  const TeacherattendanceEvent();

  @override
  List<Object> get props => [];
}

class InitialTeacherAttendance extends TeacherattendanceEvent{}

// class GetClasses extends TeacherattendanceEvent{}

class RefreshClassList extends TeacherattendanceEvent{}