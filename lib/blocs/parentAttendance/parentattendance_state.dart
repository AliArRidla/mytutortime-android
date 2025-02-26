part of 'parentattendance_bloc.dart';

abstract class ParentattendanceState extends Equatable {
  const ParentattendanceState();
  
  @override
  List<Object> get props => [];
}

class ParentattendanceInitial extends ParentattendanceState {}

class ParentattendanceStudentsLoading extends ParentattendanceState {}

class ParentattendanceStudentsLoadError extends ParentattendanceState {
  final String error;

  ParentattendanceStudentsLoadError(this.error);
  @override
  List<Object> get props => [error];
}

class ParentattendanceStudentsLoaded extends ParentattendanceState{
  final List<Child> children;
  // final List<int> selectedChildren;

  // ParentattendanceStudentsLoaded(this.children, this.selectedChildren);
  ParentattendanceStudentsLoaded(this.children);

  @override
  // List<Object> get props => [children, selectedChildren];
  List<Object> get props => [children];
}


class ParentattendanceStudentSelectedUpdated extends ParentattendanceState{
  final List<int> selectedChildren;
  final List<String> selectedName;
  final String status;

  ParentattendanceStudentSelectedUpdated(this.selectedChildren, this.selectedName, this.status);

  @override
  List<Object> get props => [selectedChildren, selectedName, status];

}

class ParentattendanceResetState extends ParentattendanceState{}