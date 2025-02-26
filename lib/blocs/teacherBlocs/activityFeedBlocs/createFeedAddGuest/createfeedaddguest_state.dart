part of 'createfeedaddguest_bloc.dart';

abstract class CreatefeedaddguestState extends Equatable {
  const CreatefeedaddguestState();
  
  @override
  List<Object> get props => [];
}

class CreatefeedaddguestInitial extends CreatefeedaddguestState {}

class CreatefeedaddguestListLoading extends CreatefeedaddguestState{}

class CreatefeedaddguestListLoadingError extends CreatefeedaddguestState{
  final String error;

  CreatefeedaddguestListLoadingError(this.error);
  @override
  List<Object> get props => [error];
}

class CreatefeedaddguestListLoaded extends CreatefeedaddguestState{
  final List<dynamic> studentList;

  CreatefeedaddguestListLoaded(this.studentList);

  @override
  List<Object> get props => [studentList];
}