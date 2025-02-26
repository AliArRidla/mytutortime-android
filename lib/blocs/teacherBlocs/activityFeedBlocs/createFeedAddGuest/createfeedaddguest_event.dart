part of 'createfeedaddguest_bloc.dart';

abstract class CreatefeedaddguestEvent extends Equatable {
  const CreatefeedaddguestEvent();

  @override
  List<Object> get props => [];
}


class CreatefeedaddguestSearchStudents extends CreatefeedaddguestEvent{

  final int classId;
  final String keyword;

  CreatefeedaddguestSearchStudents(this.classId,this.keyword);
  
  @override
  List<Object> get props => [classId,keyword];

}