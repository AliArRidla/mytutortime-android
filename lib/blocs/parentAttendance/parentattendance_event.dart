part of 'parentattendance_bloc.dart';

abstract class ParentattendanceEvent extends Equatable {
  const ParentattendanceEvent();

  @override
  List<Object> get props => [];
}

class Initial extends ParentattendanceEvent {}

class SelectStudent extends ParentattendanceEvent {
  final List<int> selectedStudents;
  final List<String> selectedName;
  final int id;
  final String name;
  final String status;

  SelectStudent(this.selectedStudents,  this.selectedName, this.id,this.name, this.status);
  @override
  List<Object> get props => [selectedStudents, selectedName, id, name, status];
}

class UnSelectStudent extends ParentattendanceEvent {
  final List<int> selectedStudents;
  final List<String> selectedName;
  final int id;
  final String name;
  final String status;

  UnSelectStudent(
      this.selectedStudents, this.selectedName, this.id, this.name, this.status);

  @override
  List<Object> get props => [selectedStudents, selectedName, id, name, status];
}


// class CheckoutStudents extends ParentattendanceEvent{
//   final List<Child> childrenList;

//   CheckoutStudents(this.childrenList);

//   @override
//   List<Object> get props => [childrenList];

// }