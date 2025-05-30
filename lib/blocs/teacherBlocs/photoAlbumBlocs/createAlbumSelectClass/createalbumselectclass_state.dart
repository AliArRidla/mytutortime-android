part of 'createalbumselectclass_bloc.dart';

abstract class CreatealbumselectclassState extends Equatable {
  const CreatealbumselectclassState();
  
  @override
  List<Object> get props => [];
}

class CreatealbumselectclassInitial extends CreatealbumselectclassState {}


class CreatealbumselectclassLoading extends CreatealbumselectclassState{}

class CreatealbumselectclassLoadingError extends CreatealbumselectclassState{
  final String error;

  CreatealbumselectclassLoadingError(this.error);

  @override
  List<Object> get props => [error];
}

class CreatealbumselectclassLoaded extends CreatealbumselectclassState{
  final List<dynamic> classList;

  CreatealbumselectclassLoaded(this.classList);

  @override
  List<Object> get props => [classList];
}

//step 4
class CreatealbumSelectClassStudents extends CreatealbumselectclassState {
  
}

class CreatealbumSelectClassStudentsLoaded extends CreatealbumselectclassState {
  final List<dynamic> classList;

  CreatealbumSelectClassStudentsLoaded(this.classList);

  @override
  List<Object> get props => [classList];
}

class CreatealbumSelectClassStudentsError extends CreatealbumselectclassState {
 final String error;
  CreatealbumSelectClassStudentsError(this.error);
  @override
  List<Object> get props => [error]; 
}

//this state to refresh the change
class CreatealbumselectclassListRefresh extends CreatealbumselectclassState{}

class CreatealbumselectclassListUpdated extends CreatealbumselectclassState{
  final List<int> selectedClassList;

  CreatealbumselectclassListUpdated(this.selectedClassList);

  @override
  List<Object> get props => [selectedClassList];

}



class CreatealbumselectClassListCreateAlbumError extends CreatealbumselectclassState{
  final String errorMsg;

  CreatealbumselectClassListCreateAlbumError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];

}

class CreatealbumselectClassListCreateAlbumLoading extends CreatealbumselectclassState{}

class CreatealbumselectClassListCreateAlbumSuccessful extends CreatealbumselectclassState{}