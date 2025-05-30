part of 'createalbumselectstudent_bloc.dart';

abstract class CreatealbumselectstudentState extends Equatable {
  const CreatealbumselectstudentState();
  
  @override
  List<Object> get props => [];
}

class CreatealbumselectstudentInitial extends CreatealbumselectstudentState {}


class CreatealbumselectstudentLoading extends CreatealbumselectstudentState{}

class CreatealbumselectstudentLoadingError extends CreatealbumselectstudentState{
  final String error;

  CreatealbumselectstudentLoadingError(this.error);

  @override
  List<Object> get props => [error];
}

class CreatealbumselectstudentLoaded extends CreatealbumselectstudentState{
  final List<dynamic> studentList;

  CreatealbumselectstudentLoaded(this.studentList);
  

  @override
  List<Object> get props => [studentList];
}

//this state to refresh the change
class CreatealbumselectstudentListRefresh extends CreatealbumselectstudentState{}

class CreatealbumselectstudentListUpdated extends CreatealbumselectstudentState{
  final List<int> selectedClassList;

  CreatealbumselectstudentListUpdated(this.selectedClassList);

  @override
  List<Object> get props => [selectedClassList];

}



class CreatealbumselectstudentListCreateAlbumError extends CreatealbumselectstudentState{
  final String errorMsg;

  CreatealbumselectstudentListCreateAlbumError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];

}

class CreatealbumselectstudentListCreateAlbumLoading extends CreatealbumselectstudentState{}

class CreatealbumselectstudentListCreateAlbumSuccessful extends CreatealbumselectstudentState{}