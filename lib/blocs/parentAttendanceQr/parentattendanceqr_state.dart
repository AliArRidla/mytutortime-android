part of 'parentattendanceqr_bloc.dart';

abstract class ParentattendanceqrState extends Equatable {
  const ParentattendanceqrState();

  @override
  List<Object> get props => [];
}

class ParentattendanceqrInitial extends ParentattendanceqrState {}

class ParentattendanceqrScanned extends ParentattendanceqrState {
  final String data;

  ParentattendanceqrScanned(this.data);
  @override
  List<Object> get props => [data];
}

class ParentattendanceqrRescan extends ParentattendanceqrState {}

class ParentattendanceqrError extends ParentattendanceqrState {
  final String error;

  ParentattendanceqrError(this.error);

  @override
  List<Object> get props => [error];
}

class ParentattendanceqrSuccessful extends ParentattendanceqrState {
  final List<Child> childrenList;
  final String operation;
  ParentattendanceqrSuccessful(this.childrenList, this.operation);

  @override
  List<Object> get props => [childrenList, operation];

}
