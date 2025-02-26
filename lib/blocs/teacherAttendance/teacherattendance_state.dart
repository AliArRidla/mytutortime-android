part of 'teacherattendance_bloc.dart';

abstract class TeacherattendanceState extends Equatable {
  const TeacherattendanceState();
  
  @override
  List<Object> get props => [];
}

class TeacherattendanceInitial extends TeacherattendanceState {}

class ClassesLoading extends TeacherattendanceState {}


class ClassesLoaded extends TeacherattendanceState {
  final List<dynamic> classList;
  

  ClassesLoaded(this.classList);

  @override 
  List<Object> get props => [classList];

}


class ClassesLoadingError extends TeacherattendanceState {
  final String error;
  ClassesLoadingError(this.error);

  @override 
  List<Object> get props => [error];
}

