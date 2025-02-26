part of 'createfeedclassstudentlist_bloc.dart';

abstract class CreatefeedclassstudentlistEvent extends Equatable {
  const CreatefeedclassstudentlistEvent();

  @override
  List<Object> get props => [];
}



class CreatefeedclassstudentlistEventInitial extends CreatefeedclassstudentlistEvent{}

// class CreatefeedclassstudentlistSelectall extends CreatefeedclassstudentlistEvent{
class CreatefeedclassstudentlistSelect extends CreatefeedclassstudentlistEvent{
  final List<dynamic> allStudentList;

  final List<int> selectedStudents;
  // final List<dynamic> allStudentList;
  // final List<Child> guestStudentList;

  // CreatefeedclassstudentlistSelectall(this.selectedStudents);
  // CreatefeedclassstudentlistSelect(this.selectedStudents, this.guestStudentList);
  CreatefeedclassstudentlistSelect(this.allStudentList,this.selectedStudents);

  @override
  List<Object> get props => [allStudentList, selectedStudents];

}

// class CreatefeedclassstudentlistaddGuest extends CreatefeedclassstudentlistEvent{
//   // final List<dynamic> allStudentinClassList;
//   final List<int> selectedStudents;
//   // final List<dynamic> addedGuestStudentList;
//   final List<Child> guestStudentList;

//   // CreatefeedclassstudentlistaddGuest(this.allStudentinClassList,this.selectedStudents,this.addedGuestStudentList);
//   CreatefeedclassstudentlistaddGuest(this.selectedStudents,this.guestStudentList);

//   @override
//   List<Object> get props => [selectedStudents,guestStudentList];
// }