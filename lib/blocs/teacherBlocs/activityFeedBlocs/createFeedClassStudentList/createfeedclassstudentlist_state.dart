part of 'createfeedclassstudentlist_bloc.dart';

abstract class CreatefeedclassstudentlistState extends Equatable {
  const CreatefeedclassstudentlistState();
  
  @override
  List<Object> get props => [];
}

class CreatefeedclassstudentlistInitial extends CreatefeedclassstudentlistState {}

class CreatefeedclassstudentSelectionProcessing extends CreatefeedclassstudentlistState{}

class CreatefeedclassstudentSelectionUpdated extends CreatefeedclassstudentlistState{
  final List<dynamic> allStudentList;
  final List<int> selectedStudents;

  CreatefeedclassstudentSelectionUpdated(this.allStudentList,this.selectedStudents);

  @override
  List<Object> get props => [allStudentList,selectedStudents];

}